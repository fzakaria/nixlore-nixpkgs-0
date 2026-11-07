From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] okms-cli: 0.5.0 -> 0.6.0
Date: Sat, 07 Nov 2026 13:17:40 +0000
Message-ID: <584481.patch.75ffe92d901e@nixpkgs.nixlore.dev>
In-Reply-To: <584481@nixpkgs.nixlore.dev>
References: <584481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584481/commits/75ffe92d901e96f31a734fb701439843a8cff229
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ok/okms-cli/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ok/okms-cli/package.nix b/pkgs/by-name/ok/okms-cli/package.nix
index 4ded50ddd191..aa0ec6fb6749 100644
--- a/pkgs/by-name/ok/okms-cli/package.nix
+++ b/pkgs/by-name/ok/okms-cli/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "okms-cli";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "ovh";
     repo = "okms-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mAHhmEB2N4TcW1axzNHtsOOc9mlUJS66CZprKIsrFyg=";
+    hash = "sha256-y07W8XuPrQ+47PdKddUhuk9S1bsAfxAfPXQCAl8mXak=";
   };
 
-  vendorHash = "sha256-/VKa35URUY4K60aN+9saFyzCgCUb0xDDTa8eSXofOtk=";
+  vendorHash = "sha256-TjFmFdDAZ5TfIcPyCnMMJNwlStSrOfBMUPAbuorE08Q=";
 
   ldflags = [
     "-s"
@@ -35,9 +35,11 @@ buildGoModule (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     homepage = "https://github.com/ovh/okms-cli";
-    changelog = "https://github.com/ovh/okms-cli/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/ovh/okms-cli/releases/tag/${finalAttrs.src.tag}";
     description = "Command Line Interface to interact with your OVHcloud KMS services";
     mainProgram = "okms";
     license = lib.licenses.asl20;
