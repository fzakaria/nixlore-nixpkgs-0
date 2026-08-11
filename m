From: "Thomas Gerbet" <thomas.gerbet@3ds.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladybird: mark vulnerable to CVE-2026-58592
Date: Tue, 11 Aug 2026 09:38:22 +0000
Message-ID: <551422.patch.c3e99a04af01@nixpkgs.nixlore.dev>
In-Reply-To: <551422@nixpkgs.nixlore.dev>
References: <551422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551422/commits/c3e99a04af018005ec22f8faf83b4e865a7185f0
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not look like it was fixed upstream.
We also appears to be missing proper maintenance within nixpkgs,
the last update has not been backported to 26.05.

Closes #538210
---
 pkgs/by-name/la/ladybird/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index 060f4a37ff83..fe41a6487a06 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -220,5 +220,8 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     mainProgram = "Ladybird";
     broken = stdenv.hostPlatform.isDarwin;
+    knownVulnerabilities = [
+      "CVE-2026-58592"
+    ];
   };
 })
