From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] process-compose: 1.78.0 -> 1.85.0
Date: Thu, 18 Dec 2025 23:38:40 +0000
Message-ID: <472218.patch.84d1cd210969@nixpkgs.nixlore.dev>
In-Reply-To: <472218@nixpkgs.nixlore.dev>
References: <472218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472218/commits/84d1cd2109692d5c2ae20cf1d984167e6a295291
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/F1bonacc1/process-compose/releases/tag/v1.85.0
Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/by-name/pr/process-compose/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pr/process-compose/package.nix b/pkgs/by-name/pr/process-compose/package.nix
index 071e4a41d743..e0957d62b074 100644
--- a/pkgs/by-name/pr/process-compose/package.nix
+++ b/pkgs/by-name/pr/process-compose/package.nix
@@ -10,13 +10,13 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "process-compose";
-  version = "1.78.0";
+  version = "1.85.0";
 
   src = fetchFromGitHub {
     owner = "F1bonacc1";
     repo = "process-compose";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-phWrEqDdyXYvxWhToV8j01nDeX9ZV12DichiYDOPaLw=";
+    hash = "sha256-8nNvlTl4qUtlNV2ebsObssYRPepPL//fe26y/wY93l4=";
 
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
@@ -46,13 +46,11 @@ buildGoModule (finalAttrs: {
     installShellFiles
   ];
 
-  vendorHash = "sha256-TsfZtq8L/FD0DsOW4T2i8BSYNq4jvqLJyOSPdrWGPq8=";
+  vendorHash = "sha256-uZFwiYTkx9TE6T0UJ+EUF8zqP4/8vWYoN+frD6KvQC0=";
 
   doCheck = false;
 
   postInstall = ''
-    mv $out/bin/{src,process-compose}
-
     installShellCompletion --cmd process-compose \
       --bash <($out/bin/process-compose completion bash) \
       --zsh <($out/bin/process-compose completion zsh) \
