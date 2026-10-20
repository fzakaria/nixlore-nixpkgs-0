From: "Samuel Silva" <samuel@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rclone-web: init at 1.1.13
Date: Tue, 20 Oct 2026 17:35:41 +0000
Message-ID: <576486.patch.c509d138d14e@nixpkgs.nixlore.dev>
In-Reply-To: <576486@nixpkgs.nixlore.dev>
References: <576486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576486/commits/c509d138d14e082b083e7595045c95f124756064
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/rc/rclone-web/package.nix | 40 ++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/rc/rclone-web/package.nix

diff --git a/pkgs/by-name/rc/rclone-web/package.nix b/pkgs/by-name/rc/rclone-web/package.nix
new file mode 100644
index 000000000000..bed9e7f10acc
--- /dev/null
+++ b/pkgs/by-name/rc/rclone-web/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "rclone-web";
+  version = "1.1.13";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "rclone";
+    repo = "rclone-web";
+    tag = finalAttrs.version;
+    hash = "sha256-DB/haO7y3k/BdIT2JDO5KtK6utYLGgPiosDaWCGhw/4=";
+  };
+
+  npmDepsHash = "sha256-eorRQSgnCuKD/WBbvlgX9gFEdlh9/ieUyOaF1WH2qhc=";
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r dist $out
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Web interface for rclone";
+    homepage = "https://github.com/rclone/rclone-web";
+    changelog = "https://github.com/rclone/rclone-web/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ znaniye ];
+    platforms = lib.platforms.all;
+  };
+})
