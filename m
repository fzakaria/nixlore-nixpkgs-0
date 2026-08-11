From: "Thomas Gerbet" <thomas.gerbet@3ds.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladybird: mark vulnerable to CVE-2026-58592
Date: Tue, 11 Aug 2026 09:49:00 +0000
Message-ID: <551423.patch.e0b5f49f510f@nixpkgs.nixlore.dev>
In-Reply-To: <551423@nixpkgs.nixlore.dev>
References: <551423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551423/commits/e0b5f49f510f845b3b1f12b3fe4ce7878f468c04
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not look like it was fixed upstream.
We also appears to be missing proper maintenance within nixpkgs,
the last update has not been backported to 26.05.

Closes #538210

(cherry picked from commit c3e99a04af018005ec22f8faf83b4e865a7185f0)
---
 pkgs/by-name/la/ladybird/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index 47d584108578..2e618f0d6c5d 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -195,5 +195,8 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     mainProgram = "Ladybird";
     broken = stdenv.hostPlatform.isDarwin;
+    knownVulnerabilities = [
+      "CVE-2026-58592"
+    ];
   };
 })
