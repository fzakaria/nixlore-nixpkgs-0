From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/nixpkgs-vet: use temporary Nix store
Date: Tue, 25 Aug 2026 21:39:03 +0000
Message-ID: <556543.patch.460b2e4ab237@nixpkgs.nixlore.dev>
In-Reply-To: <556543@nixpkgs.nixlore.dev>
References: <556543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556543/commits/460b2e4ab2375e41e54c9da5a16c8af64ec0aecf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Darwin, nixpkgs-vet fails on nix-store --init:

error: creating directory '/nix/store/.links': Operation not permitted

It happens because in contrast to Linux, /nix/store is not a private r/w
directory but the actual host /nix/store (sandboxed r/o, with existing
.links not visible).

Use a temporary writable store for all platforms.

(cherry picked from commit 2c8a0461d23ba38d0f3ebc041e4b935dd5c7f1ef)
---
 ci/nixpkgs-vet.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/ci/nixpkgs-vet.nix b/ci/nixpkgs-vet.nix
index 6bdf92eedb3f..9dd200064994 100644
--- a/ci/nixpkgs-vet.nix
+++ b/ci/nixpkgs-vet.nix
@@ -31,6 +31,7 @@ runCommand "nixpkgs-vet"
     env.NIXPKGS_VET_NIX_PACKAGE = nix;
   }
   ''
+    export NIX_STORE_DIR=$(mktemp -d)
     export NIX_STATE_DIR=$(mktemp -d)
     $NIXPKGS_VET_NIX_PACKAGE/bin/nix-store --init
 
