From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mautrix-slack: use finalAttrs
Date: Tue, 17 Nov 2026 05:50:44 +0000
Message-ID: <589342.patch.8adad284e0fd@nixpkgs.nixlore.dev>
In-Reply-To: <589342@nixpkgs.nixlore.dev>
References: <589342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589342/commits/8adad284e0fd854d150958c8467bab31d72c816e
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-slack/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-slack/package.nix b/pkgs/by-name/ma/mautrix-slack/package.nix
index 4ccea24c99ce..f74f3342c415 100644
--- a/pkgs/by-name/ma/mautrix-slack/package.nix
+++ b/pkgs/by-name/ma/mautrix-slack/package.nix
@@ -12,7 +12,7 @@
   # any issues they run into.
   withGoolm ? false,
 }:
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "mautrix-slack";
   version = "26.11";
   tag = "v0.2611.0";
@@ -20,7 +20,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "mautrix";
     repo = "slack";
-    inherit tag;
+    inherit (finalAttrs) tag;
     hash = "sha256-g8Tx+dkK+OWqchw1laJC8lInhOQk0d17dr4hwZIAqVQ";
   };
 
@@ -42,7 +42,7 @@ buildGoModule rec {
     "-s"
     "-w"
     "-X"
-    "main.Tag=${tag}"
+    "main.Tag=${finalAttrs.tag}"
   ];
 
   passthru.updateScript = nix-update-script { };
@@ -50,9 +50,9 @@ buildGoModule rec {
   meta = {
     description = "Matrix-Slack puppeting bridge";
     homepage = "https://github.com/mautrix/slack";
-    changelog = "https://github.com/mautrix/slack/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/mautrix/slack/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ BonusPlay ];
     mainProgram = "mautrix-slack";
   };
-}
+})
