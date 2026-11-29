From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-update: add missing yarn-berry-fetcher dependency
Date: Sun, 29 Nov 2026 02:03:01 +0000
Message-ID: <594841.patch.ec4969c57808@nixpkgs.nixlore.dev>
In-Reply-To: <594841@nixpkgs.nixlore.dev>
References: <594841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594841/commits/ec4969c57808fec52ef485d8c22c115d4688bb9f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v1.17.0 requires yarn-berry-fetcher to update Yarn Berry
`missingHashes`. See
<https://github.com/Mic92/nix-update/commit/ba0aa6cb0d8ebc90940b5f5a5654d6fc0f4e6185#diff-99edc7bc76211d3a5cb3cecd1857d0d12906ab794ba29160be7db81916c79489R184>.

(cherry picked from commit c4397d606258fa256bbd0c835d72cab52ad694f3)
---
 pkgs/by-name/ni/nix-update/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ni/nix-update/package.nix b/pkgs/by-name/ni/nix-update/package.nix
index 62862eb3d349..16f4f3eb1712 100644
--- a/pkgs/by-name/ni/nix-update/package.nix
+++ b/pkgs/by-name/ni/nix-update/package.nix
@@ -7,6 +7,7 @@
   nixpkgs-review,
   python3Packages,
   nix-update,
+  yarn-berry,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -33,6 +34,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       nix
       nix-prefetch-git
       nixpkgs-review
+      yarn-berry.yarn-berry-fetcher
     ])
   ];
 
