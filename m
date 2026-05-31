From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aprs-symbols: init at 0-unstable-2024-10-10
Date: Sun, 31 May 2026 15:00:32 +0000
Message-ID: <526385.patch.33fc0d9c2a0c@nixpkgs.nixlore.dev>
In-Reply-To: <526385@nixpkgs.nixlore.dev>
References: <526385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526385/commits/33fc0d9c2a0cd3ea37e70aafa7bdf0fbaeef78a5
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/aprs-symbols/package.nix | 44 ++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ap/aprs-symbols/package.nix

diff --git a/pkgs/by-name/ap/aprs-symbols/package.nix b/pkgs/by-name/ap/aprs-symbols/package.nix
new file mode 100644
index 000000000000..bab2a0d3985d
--- /dev/null
+++ b/pkgs/by-name/ap/aprs-symbols/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "aprs-symbols";
+  version = "0-unstable-2024-10-10";
+
+  src = fetchFromGitHub {
+    owner = "hessu";
+    repo = "aprs-symbols";
+    rev = "f2286a9cd43eb6ba4501250b4c39fff111e3796c";
+    sha256 = "sha256-ORjnFC8l0l+qL2xmZZwJBfpe4vgoExMpIKuGO+B5mwY=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  installPhase = ''
+    mkdir -p $out/share/aprs-symbols
+    cp README.md COPYRIGHT.md $out/share/aprs-symbols/
+    cp -r png $out/share/aprs-symbols/
+  '';
+
+  meta = {
+    description = "The aprs.fi high-resolution symbol set";
+    longDescription = ''
+      This is a new APRS symbol graphics set, which can be used by any APRS applications.
+      It targets modern high-resolution displays, including Retina and 4K displays.
+    '';
+    homepage = "https://github.com/hessu/aprs-symbols";
+    # The package contains graphics symbols with different licenses.
+    license = with lib.licenses; [
+      cc-by-sa-20
+      cc-by-30
+      publicDomain
+      unfree
+    ];
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ mafo ];
+  };
+}
