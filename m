From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] releaseTools.aggregate: support glob constituents
Date: Sun, 23 Aug 2026 05:17:06 +0000
Message-ID: <555622.patch.36f7e3e5de19@nixpkgs.nixlore.dev>
In-Reply-To: <555622@nixpkgs.nixlore.dev>
References: <555622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555622/commits/36f7e3e5de193ae9660a9bedef318c8110d344eb
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lets jobsets reference whole job subtrees by fnmatch pattern instead
of forcing their evaluation inside the aggregate.
---
 pkgs/build-support/release/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/build-support/release/default.nix b/pkgs/build-support/release/default.nix
index 6ad860d4fac9..2ac928d77916 100644
--- a/pkgs/build-support/release/default.nix
+++ b/pkgs/build-support/release/default.nix
@@ -124,12 +124,16 @@ rec {
       name,
       constituents,
       meta ? { },
+      # Interpret string constituents as fnmatch patterns matched
+      # against all job names of the jobset.
+      globConstituents ? false,
     }:
     pkgs.runCommand name
       {
         inherit constituents meta;
         preferLocalBuild = true;
         _hydraAggregate = true;
+        _hydraGlobConstituents = globConstituents;
       }
       ''
         mkdir -p $out/nix-support
