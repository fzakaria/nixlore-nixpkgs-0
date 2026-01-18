From: "ryoppippi" <1560508+ryoppippi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghq: enable tests
Date: Sun, 18 Jan 2026 13:57:29 +0000
Message-ID: <481317.patch.3e50c1650861@nixpkgs.nixlore.dev>
In-Reply-To: <481317@nixpkgs.nixlore.dev>
References: <481317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481317/commits/3e50c16508611c8381b6521150dd127b23764941
X-GitHub-Login: ryoppippi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghq/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gh/ghq/package.nix b/pkgs/by-name/gh/ghq/package.nix
index 92079c5c0fed..020768d9dc0f 100644
--- a/pkgs/by-name/gh/ghq/package.nix
+++ b/pkgs/by-name/gh/ghq/package.nix
@@ -3,9 +3,11 @@
   stdenv,
   buildGoModule,
   fetchFromGitHub,
+  gitMinimal,
   installShellFiles,
   testers,
   nix-update-script,
+  writableTmpDirAsHomeHook,
   ghq,
 }:
 
@@ -22,7 +24,10 @@ buildGoModule rec {
 
   vendorHash = "sha256-jP2Ne/EhmE3tACY1+lHucgBt3VnT4gaQisE3/gVM5Ec=";
 
-  doCheck = false;
+  nativeCheckInputs = [
+    gitMinimal
+    writableTmpDirAsHomeHook
+  ];
 
   ldflags = [
     "-X=main.Version=${version}"
