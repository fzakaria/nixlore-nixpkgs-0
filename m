From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dgraph: mark as insecure per CVE-2026-142181
Date: Wed, 09 Dec 2026 21:15:34 +0000
Message-ID: <600027.patch.fa40413acd21@nixpkgs.nixlore.dev>
In-Reply-To: <600027@nixpkgs.nixlore.dev>
References: <600027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600027/commits/fa40413acd2149ff90453f290587e285b6bba1b8
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dg/dgraph/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/dg/dgraph/package.nix b/pkgs/by-name/dg/dgraph/package.nix
index 0d8e375dbcbd..440ee0c3872a 100644
--- a/pkgs/by-name/dg/dgraph/package.nix
+++ b/pkgs/by-name/dg/dgraph/package.nix
@@ -58,5 +58,10 @@ buildGoModule (finalAttrs: {
     # Apache 2.0 because we use only build "oss"
     license = lib.licenses.asl20;
     mainProgram = "dgraph";
+
+    # https://github.com/nixos/nixpkgs/issues/599312
+    knownVulnerabilities = [
+      "CVE-2026-142181"
+    ];
   };
 })
