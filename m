From: "Kaleb Elwert" <belak@coded.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gotools: make builds reproducible
Date: Mon, 19 Oct 2026 21:13:59 +0000
Message-ID: <576125.patch.488ae9ba300f@nixpkgs.nixlore.dev>
In-Reply-To: <576125@nixpkgs.nixlore.dev>
References: <576125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576125/commits/488ae9ba300ff3b5b50b2df3c8dbfb540333ab89
X-GitHub-Login: belak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotools/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/go/gotools/package.nix b/pkgs/by-name/go/gotools/package.nix
index b142a9dda19b..416f1b7e5a99 100644
--- a/pkgs/by-name/go/gotools/package.nix
+++ b/pkgs/by-name/go/gotools/package.nix
@@ -31,6 +31,11 @@ buildGoModule (finalAttrs: {
     rm -r gopls
   '';
 
+  # Keep toolchain references, but strip temporary paths from binaries.
+  preBuild = ''
+    export GOFLAGS="$GOFLAGS -trimpath"
+  '';
+
   # Some tests start local HTTP servers which fails on macOS without this.
   __darwinAllowLocalNetworking = true;
 
