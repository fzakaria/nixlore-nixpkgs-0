From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] z3-tptp: remove
Date: Wed, 28 Oct 2026 08:09:18 +0000
Message-ID: <579961.patch.272dc1af6160@nixpkgs.nixlore.dev>
In-Reply-To: <579961@nixpkgs.nixlore.dev>
References: <579961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579961/commits/272dc1af616038ebd8a852dd40a60a78f1755d78
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream integrated TPTP support into the main Z3 executable and removed
the separate examples/tptp frontend. Users can run z3 -tptp instead.

Add a throwing alias with the migration command.

https://github.com/Z3Prover/z3/pull/9483
https://github.com/Z3Prover/z3/commit/3631d1b85c8e0b6873e6b8087f72bfccff7f5e72
---
 pkgs/by-name/z3/z3-tptp/package.nix | 35 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/z3/z3-tptp/package.nix

diff --git a/pkgs/by-name/z3/z3-tptp/package.nix b/pkgs/by-name/z3/z3-tptp/package.nix
deleted file mode 100644
index dc8c43362fb2..000000000000
--- a/pkgs/by-name/z3/z3-tptp/package.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  stdenv,
-  z3,
-  cmake,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "z3-tptp";
-  version = z3.version;
-
-  src = z3.src;
-
-  sourceRoot = "${finalAttrs.src.name}/examples/tptp";
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ z3 ];
-
-  preConfigure = ''
-    echo 'set(Z3_LIBRARIES "-lz3")' >> CMakeLists.new
-    cat CMakeLists.txt | grep -E 'add_executable|project|link_libraries' >> CMakeLists.new
-    mv CMakeLists.new CMakeLists.txt
-  '';
-
-  installPhase = ''
-    mkdir -p "$out/bin"
-    cp "z3_tptp5" "$out/bin/"
-    ln -s "z3_tptp5" "$out/bin/z3-tptp"
-  '';
-
-  meta = {
-    inherit (z3.meta) license homepage platforms;
-    description = "TPTP wrapper for Z3 prover";
-    maintainers = z3.meta.maintainers ++ [ lib.maintainers.raskin ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6afd54a8733c..8bcc09cec9b4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -3276,6 +3276,7 @@ mapAliases {
   youtube-music = lib.warnOnInstantiate "'youtube-music' has been renamed to 'pear-desktop'" pear-desktop; # Added 2025-12-23
   yubikey-manager-qt = throw "'yubikey-manager-qt' has been removed due to being archived upstream. Consider using 'yubioath-flutter' instead."; # Added 2025-06-07
   yubikey-personalization-gui = throw "'yubikey-personalization-gui' has been removed due to being archived upstream. Consider using 'yubioath-flutter' instead."; # Added 2025-06-07
+  z3-tptp = throw "z3-tptp has been removed because Z3 now has built-in TPTP support; use 'z3 -tptp' instead."; # Added 2026-10-29
   zabbix72 = throw "'zabbix72' was removed as it has reached its end of life"; # Added 2026-02-11
   zabbix-agent2-plugin-postgresql = throw "'zabbix-agent2-plugin-postgresql' is moved to 'zabbix74.plugins.postgresql'"; # Added 2026-09-27
   zandronum-alpha = throw "'zandronum-alpha' has been removed as it was broken and the stable version has caught up"; # Added 2025-10-19
