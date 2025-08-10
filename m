From: "Bas Nijholt" <basnijholt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] ollama: fix source hash for version 0.11.0
Date: Sun, 10 Aug 2025 10:25:14 +0000
Message-ID: <432486.patch.94f0ca6417f1@nixpkgs.nixlore.dev>
In-Reply-To: <432486@nixpkgs.nixlore.dev>
References: <432486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432486/commits/94f0ca6417f1a2f2fed2b036cd92a99497abb55f
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current hash in package.nix doesn't match the actual v0.11.0
source,
causing build failures with hash mismatch errors.

Update hash from
sha256-fBoSt/chnxnlD6/HsWeMX9TR7Du7RCOmWcqCKamyK7A=
to sha256-po7BxJAj9eOpOaXsLDmw6/1RyjXPtXza0YUv0pVojZ0=

This follows nixpkgs conventions:
- PR title: package: brief description
- Commit message: explains what and why, with specific details
about the hash change

(cherry picked from commit 49a95e445e8f29b6f60cfca13b7d86d809b71264)
---
 pkgs/by-name/ol/ollama/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 2b0cdf39d8be..a0c2d6afabb7 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -122,7 +122,7 @@ goBuild (finalAttrs: {
     owner = "ollama";
     repo = "ollama";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fBoSt/chnxnlD6/HsWeMX9TR7Du7RCOmWcqCKamyK7A=";
+    hash = "sha256-po7BxJAj9eOpOaXsLDmw6/1RyjXPtXza0YUv0pVojZ0=";
     fetchSubmodules = true;
   };
 
