From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/eval/compare: fix without owners
Date: Sun, 02 Nov 2025 16:32:32 +0000
Message-ID: <457843.patch.c0b6cc938773@nixpkgs.nixlore.dev>
In-Reply-To: <457843@nixpkgs.nixlore.dev>
References: <457843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457843/commits/c0b6cc938773fd1beb71a57a2cfd38682f390526
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even without relevant owners, the owners.txt file must be created,
otherwise the next job will fail.
---
 ci/eval/compare/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
index 571e6ba41068..9791d26e9550 100644
--- a/ci/eval/compare/default.nix
+++ b/ci/eval/compare/default.nix
@@ -230,6 +230,7 @@ runCommand "compare"
     echo "This PR touches ''${#touchedFiles[@]} files"
 
     # TODO: Move ci/OWNERS to Nix and produce owners.json instead of owners.txt.
+    touch "$out/owners.txt"
     for file in "''${touchedFiles[@]}"; do
         result=$(codeowners --file "${ownersFile}" "$file")
 
