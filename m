From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] notation: fix tests with darwin sandbox on
Date: Thu, 13 Nov 2025 15:04:39 +0000
Message-ID: <461273.patch.5ad9e1b2fe31@nixpkgs.nixlore.dev>
In-Reply-To: <461273@nixpkgs.nixlore.dev>
References: <461273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461273/commits/5ad9e1b2fe31395b4e2a2741432ac50a8719e411
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notation/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/no/notation/package.nix b/pkgs/by-name/no/notation/package.nix
index 74b6b09ca5e9..c3afde4cb20d 100644
--- a/pkgs/by-name/no/notation/package.nix
+++ b/pkgs/by-name/no/notation/package.nix
@@ -32,6 +32,9 @@ buildGoModule (finalAttrs: {
     "./test/e2e"
   ];
 
+  # tests bind to localhost
+  __darwinAllowLocalNetworking = true;
+
   ldflags = [
     "-s"
     "-w"
