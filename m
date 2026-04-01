From: "n3tcat" <webmaster@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] kicad: add patch to handle zipped stpZ files properly
Date: Wed, 01 Apr 2026 23:35:43 +0000
Message-ID: <505852.patch.21302d533131@nixpkgs.nixlore.dev>
In-Reply-To: <505852@nixpkgs.nixlore.dev>
References: <505852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505852/commits/21302d533131e2b0b2d1f894b09469231ae8fa01
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kicad/base.nix         | 12 +++++++++++-
 pkgs/by-name/ki/kicad/uncompress.patch | 25 +++++++++++++++++++++++++
 2 files changed, 36 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ki/kicad/uncompress.patch

diff --git a/pkgs/by-name/ki/kicad/base.nix b/pkgs/by-name/ki/kicad/base.nix
index 55976ff0e8c9..1420a0511659 100644
--- a/pkgs/by-name/ki/kicad/base.nix
+++ b/pkgs/by-name/ki/kicad/base.nix
@@ -89,7 +89,17 @@ stdenv.mkDerivation (finalAttrs: {
     ./writable.patch
     # https://gitlab.com/kicad/code/kicad/-/issues/15687
     ./runtime_stock_data_path.patch
-  ];
+  ]
+  ++ (
+    if stable && !testing then
+      [
+        # don't throw non-zero error codes when working with zipped stlZ files
+        # (upstreamed into Kicad 10: https://gitlab.com/kicad/code/kicad/-/merge_requests/2531)
+        ./uncompress.patch
+      ]
+    else
+      [ ]
+  );
 
   # tagged releases don't have "unknown"
   # kicad testing and nightlies use git describe --dirty
diff --git a/pkgs/by-name/ki/kicad/uncompress.patch b/pkgs/by-name/ki/kicad/uncompress.patch
new file mode 100644
index 000000000000..b5db5f2039a7
--- /dev/null
+++ b/pkgs/by-name/ki/kicad/uncompress.patch
@@ -0,0 +1,25 @@
+--- a/pcbnew/exporters/step/step_pcb_model.cpp
++++ b/pcbnew/exporters/step/step_pcb_model.cpp
+@@ -3365,9 +3365,7 @@ bool STEP_PCB_MODEL::getModelLabel( const wxString& aBaseName, const wxString& a
+                 }
+                 catch( ... )
+                 {
+-                    m_reporter->Report(
+-                            wxString::Format( wxT( "failed to decompress '%s'." ), aFileName ),
+-                            RPT_SEVERITY_ERROR );
++                    // ignore - we try unzipping it below
+                 }
+
+                 if( expanded.empty() )
+@@ -3382,6 +3380,11 @@ bool STEP_PCB_MODEL::getModelLabel( const wxString& aBaseName, const wxString& a
+                         izipfile.Read( ofile );
+                         success = true;
+                     }
++                    else
++                    {
++                        m_reporter->Report( wxString::Format( wxT( "failed to decompress '%s'." ), aFileName ),
++                                            RPT_SEVERITY_ERROR );
++                    }
+                 }
+                 else
+                 {
