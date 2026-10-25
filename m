From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] losslesscut: add meta.changelog only when src.tag is not null
Date: Sun, 25 Oct 2026 17:37:33 +0000
Message-ID: <578915.patch.df696a8704d4@nixpkgs.nixlore.dev>
In-Reply-To: <578915@nixpkgs.nixlore.dev>
References: <578915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578915/commits/df696a8704d4d355e8761a33d64c22ec70ca2edf
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/losslesscut/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
index 34ba3c4d8a7f..ac6f1b7f0fef 100644
--- a/pkgs/by-name/lo/losslesscut/package.nix
+++ b/pkgs/by-name/lo/losslesscut/package.nix
@@ -226,7 +226,8 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Swiss army knife of lossless video/audio editing";
     homepage = "https://losslesscut.app/";
-    changelog = "https://github.com/mifi/lossless-cut/releases/tag/${finalAttrs.src.tag}";
+    ${if finalAttrs.src.tag != null then "changelog" else null} =
+      "https://github.com/mifi/lossless-cut/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Only;
     # electron-builder needs `codesign` for ad-hoc signing on darwin
     broken = stdenv.hostPlatform.isDarwin;
