From: "Alex Ionescu" <github@ionescu.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] owntracks-frontend: init at 2.15.3
Date: Wed, 25 Mar 2026 03:44:29 +0000
Message-ID: <503243.patch.3f1befe1f125@nixpkgs.nixlore.dev>
In-Reply-To: <503243@nixpkgs.nixlore.dev>
References: <503243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503243/commits/3f1befe1f125e505ccf3a2490b135491093352ff
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ow/owntracks-frontend/package.nix | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ow/owntracks-frontend/package.nix

diff --git a/pkgs/by-name/ow/owntracks-frontend/package.nix b/pkgs/by-name/ow/owntracks-frontend/package.nix
new file mode 100644
index 000000000000..7f8b5b5ae170
--- /dev/null
+++ b/pkgs/by-name/ow/owntracks-frontend/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "owntracks-frontend";
+  version = "2.15.3";
+
+  src = fetchFromGitHub {
+    owner = "owntracks";
+    repo = "frontend";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-omNsCD6sPwPrC+PdyftGDUeZA8nOHkHkRHC+oHFC0eM=";
+  };
+  npmDepsHash = "sha256-sZkOvffpRoUTbIXpskuVSbX4+k1jiwIbqW4ckBwnEHM=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/owntracks-frontend
+    cp -r dist/* $out/share/owntracks-frontend
+    cp dist/config/config.example.js $out/share/owntracks-frontend/config/config.js
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Web interface for OwnTracks";
+    homepage = "https://github.com/owntracks/frontend";
+    changelog = "https://github.com/owntracks/frontend/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.aionescu ];
+    platforms = lib.platforms.linux;
+  };
+})
