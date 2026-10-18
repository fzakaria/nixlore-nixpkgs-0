From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.easy-floorplan: init at 3.1.0
Date: Sun, 18 Oct 2026 13:54:17 +0000
Message-ID: <575615.patch.9005825dd950@nixpkgs.nixlore.dev>
In-Reply-To: <575615@nixpkgs.nixlore.dev>
References: <575615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575615/commits/9005825dd9507663bc01c92291776f01bc21ff53
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../easy-floorplan/package.nix                | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/easy-floorplan/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/easy-floorplan/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/easy-floorplan/package.nix
new file mode 100644
index 000000000000..8c4d11b071cd
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/easy-floorplan/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "easy-floorplan";
+  version = "3.1.0";
+
+  src = fetchFromGitHub {
+    owner = "nicosandller";
+    repo = "easy-floorplan";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PavhBlVsuCL1cG2zVhiWKUmmsCbj9nEvXXXX8ehlL64=";
+  };
+
+  npmDepsHash = "sha256-hY9YRAac/gr2iOQD5ionYKh1mCh4tgXGIpXjFPjcHeE=";
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 dist/easy-floorplan-card.js $out/easy-floorplan.js
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Interactive Home Assistant floorplan card with a visual drag-and-drop editor";
+    homepage = "https://github.com/nicosandller/easy-floorplan";
+    changelog = "https://github.com/nicosandller/easy-floorplan/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ rhoriguchi ];
+    platforms = lib.platforms.all;
+  };
+})
