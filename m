From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci/parse: fix potential race condition
Date: Sat, 18 Oct 2025 18:22:36 +0000
Message-ID: <453288.patch.5f306bed7b69@nixpkgs.nixlore.dev>
In-Reply-To: <453288@nixpkgs.nixlore.dev>
References: <453288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453288/commits/5f306bed7b69511a7a4a79e63e434b815354b9c9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The parse check runs multiple `nix-instantiate` processes in parallel -
and they can error out with "SQLite database '...' is busy" while
setting up the state directories. This was observed once locally.

Initialising the store should fix this.

(cherry picked from commit a2def7f914228fd55a6a0dfa0b40577f0edfb7e3)
---
 ci/parse.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/ci/parse.nix b/ci/parse.nix
index 9625ad376de3..14fd1e719547 100644
--- a/ci/parse.nix
+++ b/ci/parse.nix
@@ -20,6 +20,7 @@ runCommand "nix-parse-${nix.name}"
   ''
     export NIX_STORE_DIR=$TMPDIR/store
     export NIX_STATE_DIR=$TMPDIR/state
+    nix-store --init
 
     cd "${nixpkgs}"
 
