From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] livepeer: 0.8.8 -> 0.8.10
Date: Wed, 13 May 2026 05:20:46 +0000
Message-ID: <519649.patch.101723048610@nixpkgs.nixlore.dev>
In-Reply-To: <519649@nixpkgs.nixlore.dev>
References: <519649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519649/commits/10172304861000b20abab27629b2c06abe325d8e
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livepeer/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/livepeer/package.nix b/pkgs/by-name/li/livepeer/package.nix
index ad10b7ef8a1e..8c9451d47023 100644
--- a/pkgs/by-name/li/livepeer/package.nix
+++ b/pkgs/by-name/li/livepeer/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "livepeer";
-  version = "0.8.8";
+  version = "0.8.10";
 
   proxyVendor = true;
-  vendorHash = "sha256-cEpRLnLR0ia5vvoJ8Fwk/0qgvsnYw7vSpyS9BJQ8UfY=";
+  vendorHash = "sha256-Cn7GHNrFjGgzKPjSVGnoRE9Q2gd3Ji/ZrdVGB9v+0A8=";
 
   src = fetchFromGitHub {
     owner = "livepeer";
     repo = "go-livepeer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DVgB/pE3nq6oHzLi+g/WUMQqrmXvJhPub7bmeLgyEDQ=";
+    hash = "sha256-jz8lgZItPDzAGKJrAFLiEUJ5nyTdw6kGneP6LtmWDYw=";
   };
 
   nativeBuildInputs = [
@@ -31,6 +31,10 @@ buildGoModule (finalAttrs: {
     gnutls
   ];
 
+  CGO_LDFLAGS = [
+    "-lm"
+  ];
+
   __darwinAllowLocalNetworking = true;
 
   postPatch = ''
