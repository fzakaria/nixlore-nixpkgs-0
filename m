From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] promptfoo: fix build with nodejs_24
Date: Wed, 31 Dec 2025 04:58:41 +0000
Message-ID: <475485.patch.324aa4ea21ca@nixpkgs.nixlore.dev>
In-Reply-To: <475485@nixpkgs.nixlore.dev>
References: <475485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475485/commits/324aa4ea21ca6d3bcbb7a421ad6e9250e9c9fe64
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/promptfoo/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pr/promptfoo/package.nix b/pkgs/by-name/pr/promptfoo/package.nix
index d8e0ef7e37fa..e59916cc03e5 100644
--- a/pkgs/by-name/pr/promptfoo/package.nix
+++ b/pkgs/by-name/pr/promptfoo/package.nix
@@ -1,5 +1,6 @@
 {
   buildNpmPackage,
+  nodejs_22,
   fetchFromGitHub,
   lib,
 }:
@@ -17,6 +18,9 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsHash = "sha256-mpe00J5iRwaH7hJIDP3fDuJSUOKk01COpOOvF1YJMyg=";
 
+  # https://github.com/NixOS/nixpkgs/issues/474535
+  nodejs = nodejs_22;
+
   # don't fetch playwright binary
   env.PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = "1";
 
