From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/nixpkgs-vet: try to fix race
Date: Sat, 18 Oct 2025 12:41:21 +0000
Message-ID: <453216.patch.baa2edadb001@nixpkgs.nixlore.dev>
In-Reply-To: <453216@nixpkgs.nixlore.dev>
References: <453216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453216/commits/baa2edadb001ec44e19b6f38a9aaa5e44eb515c8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is another attempt at fixing the annoying nixpkgs-vet errors in CI,
which just throw with `error: SQLite database '...' is busy`.

The assumption is that this happens while initially setting up the state
directories. nixpkgs-vet runs `nix-instantiate` on both the base and the
head commit and these two could interfere.

(cherry picked from commit 8db9fa116b7332f231cbd0fe8ce74f52b874e5c1)
---
 ci/nixpkgs-vet.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/ci/nixpkgs-vet.nix b/ci/nixpkgs-vet.nix
index 7c11dffc4f9b..6bdf92eedb3f 100644
--- a/ci/nixpkgs-vet.nix
+++ b/ci/nixpkgs-vet.nix
@@ -32,6 +32,7 @@ runCommand "nixpkgs-vet"
   }
   ''
     export NIX_STATE_DIR=$(mktemp -d)
+    $NIXPKGS_VET_NIX_PACKAGE/bin/nix-store --init
 
     nixpkgs-vet --base ${filteredBase} ${filteredHead}
 
