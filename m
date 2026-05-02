From: "Emil Fresk" <emil.fresk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad: Workaround for #515658
Date: Sat, 02 May 2026 06:55:53 +0000
Message-ID: <515763.patch.7be0999a5016@nixpkgs.nixlore.dev>
In-Reply-To: <515763@nixpkgs.nixlore.dev>
References: <515763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515763/commits/7be0999a5016dfa8b19ae76cdc061ddd668f3aef
X-GitHub-Login: korken89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kicad/base.nix                |  2 +
 .../ki/kicad/default_lib_table_paths.patch    | 47 +++++++++++++++++++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ki/kicad/default_lib_table_paths.patch

diff --git a/pkgs/by-name/ki/kicad/base.nix b/pkgs/by-name/ki/kicad/base.nix
index 55976ff0e8c9..754749d0c48e 100644
--- a/pkgs/by-name/ki/kicad/base.nix
+++ b/pkgs/by-name/ki/kicad/base.nix
@@ -89,6 +89,8 @@ stdenv.mkDerivation (finalAttrs: {
     ./writable.patch
     # https://gitlab.com/kicad/code/kicad/-/issues/15687
     ./runtime_stock_data_path.patch
+    # https://github.com/NixOS/nixpkgs/issues/515658
+    ./default_lib_table_paths.patch
   ];
 
   # tagged releases don't have "unknown"
diff --git a/pkgs/by-name/ki/kicad/default_lib_table_paths.patch b/pkgs/by-name/ki/kicad/default_lib_table_paths.patch
new file mode 100644
index 000000000000..ff4d6379eea7
--- /dev/null
+++ b/pkgs/by-name/ki/kicad/default_lib_table_paths.patch
@@ -0,0 +1,47 @@
+Workaround for https://github.com/NixOS/nixpkgs/issues/515658.
+
+KICAD_LIBRARY_DATA is baked in at compile time and points at the kicad
+base derivation, which on Nix does not contain the symbol or footprint
+template tables (those ship in separate derivations).  When KiCad runs
+its first-time setup it copies the URI from that nonexistent
+share/kicad/template/{sym,fp}-lib-table into the user's global library
+table, leaving the user with no built-in libraries.
+
+Point the default rows at the per-library env vars exposed by the
+wrapper (KICAD10_SYMBOL_DIR, KICAD10_FOOTPRINT_DIR) so the URIs resolve
+to the actual library locations.
+
+diff --git a/common/libraries/library_manager.cpp b/common/libraries/library_manager.cpp
+--- a/common/libraries/library_manager.cpp
++++ b/common/libraries/library_manager.cpp
+@@ -415,10 +415,28 @@ bool LIBRARY_MANAGER::CreateGlobalTable( LIBRARY_TABLE_TYPE aType, bool aPopulat
+     if( aPopulateDefaultLibraries )
+     {
+         LIBRARY_TABLE_ROW& chained = table.InsertRow();
+-        chained.SetType( LIBRARY_TABLE_ROW::TABLE_TYPE_NAME );
+         chained.SetNickname( wxT( "KiCad" ) );
+         chained.SetDescription( _( "KiCad Default Libraries" ) );
+-        chained.SetURI( defaultLib.GetFullPath() );
++
++        // Nixpkgs ships symbol/footprint libraries from separate derivations, so the
++        // compile-time KICAD_LIBRARY_DATA path is empty.  Point the default rows at
++        // the per-library env vars exposed by the wrapper instead.  See
++        // https://github.com/NixOS/nixpkgs/issues/515658
++        switch( aType )
++        {
++        case LIBRARY_TABLE_TYPE::SYMBOL:
++            chained.SetType( wxT( "KiCad" ) );
++            chained.SetURI( wxT( "${KICAD10_SYMBOL_DIR}" ) );
++            break;
++        case LIBRARY_TABLE_TYPE::FOOTPRINT:
++            chained.SetType( LIBRARY_TABLE_ROW::TABLE_TYPE_NAME );
++            chained.SetURI( wxT( "${KICAD10_FOOTPRINT_DIR}/../template/fp-lib-table" ) );
++            break;
++        default:
++            chained.SetType( LIBRARY_TABLE_ROW::TABLE_TYPE_NAME );
++            chained.SetURI( defaultLib.GetFullPath() );
++            break;
++        }
+     }
+
+     try
