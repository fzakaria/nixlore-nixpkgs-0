From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.polars: fix the mimalloc flag
Date: Mon, 02 Feb 2026 13:20:58 +0000
Message-ID: <486282.patch.34a348a0590f@nixpkgs.nixlore.dev>
In-Reply-To: <486282@nixpkgs.nixlore.dev>
References: <486282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486282/commits/34a348a0590f88fece4c5a1773fbbc7b94c70445
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/pola-rs/polars/pull/16365, the proper way to
use the mimalloc allocator is the allocator=mimalloc config options,
instead of use_mimalloc.

Update our packaging accordingly
---
 pkgs/development/python-modules/polars/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix
index bdd9e72e8290..b4bb2b5ab9cb 100644
--- a/pkgs/development/python-modules/polars/default.nix
+++ b/pkgs/development/python-modules/polars/default.nix
@@ -97,7 +97,7 @@ buildPythonPackage rec {
 
     RUSTFLAGS = lib.concatStringsSep " " (
       lib.optionals (polarsMemoryAllocator.pname == "mimalloc") [
-        "--cfg use_mimalloc"
+        "--cfg allocator=\"mimalloc\""
       ]
     );
     RUST_BACKTRACE = true;
