From: "Mukul Agarwal" <vcs@agarmu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zotero: sign .app bundle on darwin
Date: Sun, 12 Jul 2026 16:34:09 +0000
Message-ID: <541100.patch.bba87362a316@nixpkgs.nixlore.dev>
In-Reply-To: <541100@nixpkgs.nixlore.dev>
References: <541100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541100/commits/bba87362a316e95c87fecd2747a68841e7159410
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 37121b66bb50d612ffceae96780b0945f838ccc2)
---
 pkgs/by-name/zo/zotero/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
index 87f409fcef08..ac26b577a26e 100644
--- a/pkgs/by-name/zo/zotero/package.nix
+++ b/pkgs/by-name/zo/zotero/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   buildNpmPackage,
+  darwin,
   nodejs_22,
   perl,
   python3,
@@ -183,6 +184,7 @@ buildNpmPackage (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     makeBinaryWrapper
+    darwin.autoSignDarwinBinariesHook
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     wrapGAppsHook3
