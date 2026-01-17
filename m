From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] cabal2nix: remove nix from the wrapper
Date: Sat, 17 Jan 2026 11:56:21 +0000
Message-ID: <481003.patch.e0710dc8afd7@nixpkgs.nixlore.dev>
In-Reply-To: <481003@nixpkgs.nixlore.dev>
References: <481003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481003/commits/e0710dc8afd7e8e786a72aace9f5b874f099bb4d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can almost safely assume that Nix is installed on the system and
cabal2nix just needs nix-prefetch-url which is a pretty stable CLI.

Removing it from the wrapper prevents situations where we'd pull in Nix
when the user actually prefers Lix. There are currently no provisions
for dealing with this and overlaying pkgs.nix is (no longer) feasible.
There is also no guarantee that daemon protocols are going to stay
compatible going forward.
---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04751798c858..e225ab1d43f1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1700,7 +1700,6 @@ with pkgs;
       wrapProgram $out/bin/cabal2nix \
         --prefix PATH ":" "${
           lib.makeBinPath [
-            nix
             nix-prefetch-scripts
           ]
         }"
