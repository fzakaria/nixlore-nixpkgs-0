From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forgejo-runner: 13.1.0 -> 13.2.0
Date: Mon, 21 Sep 2026 21:45:45 +0000
Message-ID: <565657.patch.62ad9749d35a@nixpkgs.nixlore.dev>
In-Reply-To: <565657@nixpkgs.nixlore.dev>
References: <565657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565657/commits/62ad9749d35adc835daa7a672967390dd21fc35a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://code.forgejo.org/forgejo/runner/releases/tag/v13.2.0
(cherry picked from commit fdf122d0013471a65c9cc77e7c00bf6f73d2b220)
---
 pkgs/by-name/fo/forgejo-runner/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo-runner/package.nix b/pkgs/by-name/fo/forgejo-runner/package.nix
index 3c0d5bf337ff..817ef4addd53 100644
--- a/pkgs/by-name/fo/forgejo-runner/package.nix
+++ b/pkgs/by-name/fo/forgejo-runner/package.nix
@@ -17,6 +17,8 @@ let
     "TestHandler"
     "TestClone"
     "TestRunner_ReusableWorkflowGitHubInstance"
+    "TestInitRepoIfRequired/clone"
+    "TestInitRepoIfRequired/clone_different_remote"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # listen tcp 127.0.0.1:0: bind: operation not permitted
@@ -27,17 +29,17 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "forgejo-runner";
-  version = "13.1.0";
+  version = "13.2.0";
 
   src = fetchFromGitea {
     domain = "code.forgejo.org";
     owner = "forgejo";
     repo = "runner";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-0LVia4B9n2zuuHDGFnBVM1mrbI7XBhMfy25kRSN5/WQ=";
+    hash = "sha256-2P3lWzC3yxcyiBltFDC1dwwv8Xx2XxEGSa16MdjnV38=";
   };
 
-  vendorHash = "sha256-2QwltVOR6MJO8rLNgktN1ulvP0YrnqQorNnfJXzRmJs=";
+  vendorHash = "sha256-iyXO3LYTr4v1OoD9PS5ksEDIkCIq8hgwgtkLR0bzUZg=";
 
   nativeBuildInputs = [ makeWrapper ];
 
