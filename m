From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmTools: fix crc32c module load on newer kernels
Date: Wed, 11 Feb 2026 19:20:08 +0000
Message-ID: <489507.patch.c509bb147d6d@nixpkgs.nixlore.dev>
In-Reply-To: <489507@nixpkgs.nixlore.dev>
References: <489507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489507/commits/c509bb147d6d987db1e649755228fbd4b0c132f3
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newer kernels do not have a module called `crc32c_generic`, however the
module alias `crc32` points to the right thing on kernels from 5.10 and
onward.
---
 pkgs/build-support/vm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index cf5c72b001c2..56cded54d861 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -41,7 +41,7 @@
     "virtio_rng"
     "ext4"
     "virtiofs"
-    "crc32c_generic"
+    "crc32c"
   ],
 }:
 
