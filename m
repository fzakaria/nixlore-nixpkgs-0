From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apprun-cli: fix update script to exclude v0 prereleases
Date: Sun, 28 Sep 2025 02:34:36 +0000
Message-ID: <446818.patch.b218c5a44f78@nixpkgs.nixlore.dev>
In-Reply-To: <446818@nixpkgs.nixlore.dev>
References: <446818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446818/commits/b218c5a44f787678f93b7fe90e94191c54658067
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apprun-cli/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/apprun-cli/package.nix b/pkgs/by-name/ap/apprun-cli/package.nix
index 59ecc2de345c..359b95048205 100644
--- a/pkgs/by-name/ap/apprun-cli/package.nix
+++ b/pkgs/by-name/ap/apprun-cli/package.nix
@@ -23,7 +23,14 @@ buildGoModule rec {
     "-w"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      # Until a stable version is released, v0 tags are incorrectly recognized as the latest,
+      # so specify minor releases
+      "^v0.([0-9.]+)$"
+    ];
+  };
 
   meta = {
     description = "CLI for sakura AppRun";
