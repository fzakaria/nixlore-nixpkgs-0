From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] infracost: 0.10.38 -> 0.10.42
Date: Mon, 28 Jul 2025 18:28:10 +0000
Message-ID: <429158.patch.e5840043dff9@nixpkgs.nixlore.dev>
In-Reply-To: <429158@nixpkgs.nixlore.dev>
References: <429158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429158/commits/e5840043dff949bb983cdf56e6811ba39a22fb60
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/infracost/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/infracost/package.nix b/pkgs/by-name/in/infracost/package.nix
index c318fbf8dae0..1ecac7d6c471 100644
--- a/pkgs/by-name/in/infracost/package.nix
+++ b/pkgs/by-name/in/infracost/package.nix
@@ -7,15 +7,15 @@
 
 buildGoModule rec {
   pname = "infracost";
-  version = "0.10.38";
+  version = "0.10.42";
 
   src = fetchFromGitHub {
     owner = "infracost";
     rev = "v${version}";
     repo = "infracost";
-    sha256 = "sha256-cnZ7ASYm1IhlqskWMEWzaAG6XKEex7P3akjmYUjHSzc=";
+    sha256 = "sha256-o6QVD6zZUs8eGTavxBhlcdiiBgG8w5fiYsb3ohHh+Vg=";
   };
-  vendorHash = "sha256-bLSj4/+7h0uHdR956VL4iLqRddKV5Ac+FIL1zJxPCW8=";
+  vendorHash = "sha256-So2D6FNX0SETgC1B0tKVDy0JlImHokJWB2roklonuMY=";
 
   ldflags = [
     "-s"
@@ -36,6 +36,7 @@ buildGoModule rec {
     # remove tests that require networking
     rm cmd/infracost/{breakdown,comment,diff,hcl,run,upload}_test.go
     rm cmd/infracost/comment_{azure_repos,bitbucket,github,gitlab}_test.go
+    rm internal/providers/terraform/hcl_provider_test.go
   '';
 
   checkFlags = [
