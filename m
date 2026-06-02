From: "puttaalu" <ashik@inflo.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] font-smc-rachana: init at 20241013
Date: Tue, 02 Jun 2026 19:25:00 +0000
Message-ID: <527265.patch.f279e5a317d4@nixpkgs.nixlore.dev>
In-Reply-To: <527265@nixpkgs.nixlore.dev>
References: <527265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527265/commits/f279e5a317d490ab35912d60b1609803e4629b46
X-GitHub-Login: aashiks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/font-smc-rachana/package.nix | 35 ++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/fo/font-smc-rachana/package.nix

diff --git a/pkgs/by-name/fo/font-smc-rachana/package.nix b/pkgs/by-name/fo/font-smc-rachana/package.nix
new file mode 100644
index 000000000000..7039e68a9b28
--- /dev/null
+++ b/pkgs/by-name/fo/font-smc-rachana/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "font-smc-rachana";
+  version = "20241013";
+
+  src = fetchzip {
+    url = "https://smc.org.in/downloads/fonts/rachana/rachana.zip";
+    hash = "sha256-csfMs4B6BD+yap/AaWpm4kQDsR/WNMrym6szM5iZNJo=";
+    stripRoot = false;
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    find . -name "*.otf" -exec install -Dm644 {} -t "$out/share/fonts/opentype" \;
+    find . -name "*.ttf" -exec install -Dm644 {} -t "$out/share/fonts/truetype" \;
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Traditional orthographic Malayalam typeface by SMC";
+    homepage = "https://smc.org.in/fonts/rachana";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ aashiks ];
+  };
+})
