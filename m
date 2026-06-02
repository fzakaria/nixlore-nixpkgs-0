From: "puttaalu" <ashik@inflo.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] font-smc-gayathri: init at 20241013
Date: Tue, 02 Jun 2026 19:24:53 +0000
Message-ID: <527265.patch.879b22dd0975@nixpkgs.nixlore.dev>
In-Reply-To: <527265@nixpkgs.nixlore.dev>
References: <527265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527265/commits/879b22dd09756088bfadbc4cbda28f72393a1978
X-GitHub-Login: aashiks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/font-smc-gayathri/package.nix | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/fo/font-smc-gayathri/package.nix

diff --git a/pkgs/by-name/fo/font-smc-gayathri/package.nix b/pkgs/by-name/fo/font-smc-gayathri/package.nix
new file mode 100644
index 000000000000..21d5fc584e85
--- /dev/null
+++ b/pkgs/by-name/fo/font-smc-gayathri/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "font-smc-gayathri";
+  version = "20241013";
+
+  src = fetchzip {
+    url = "https://smc.org.in/downloads/fonts/gayathri/gayathri.zip";
+    hash = "sha256-p9KZi31Na4hfUuDsKj4OXjc9s6J/8xMeuszlL5oVauQ=";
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
+    description = "Thin Malayalam typeface with regular and bold styles by SMC";
+    homepage = "https://smc.org.in/fonts/gayathri";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ aashiks ];
+  };
+})
