From: =?utf-8?q?Viorel-C=C4=83t=C4=83lin_R=C4=83pi=C8=9Beanu?= <rapiteanu.catalin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taglib_1: patch CVE-2023-47466
Date: Sun, 06 Dec 2026 21:45:20 +0000
Message-ID: <598476.patch.4759e55a784a@nixpkgs.nixlore.dev>
In-Reply-To: <598476@nixpkgs.nixlore.dev>
References: <598476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598476/commits/4759e55a784a10913146c50eaa85e1d3d38e12b8
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport the upstream fix (dfa33bec) that checks for an empty RIFF
chunk vector before updateGlobalSize() calls front(). Fetch the
upstream patch and restrict it to the code change because the full
commit also adds a binary WAV test fixture. TagLib 2.0 contains
the fix. VLC 3.0.24 still uses the 1.13.1 legacy attribute.
---
 pkgs/by-name/ta/taglib_1/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ta/taglib_1/package.nix b/pkgs/by-name/ta/taglib_1/package.nix
index 72ced5301a8b..5fe99f73a4d1 100644
--- a/pkgs/by-name/ta/taglib_1/package.nix
+++ b/pkgs/by-name/ta/taglib_1/package.nix
@@ -25,6 +25,12 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/taglib/taglib/commit/967aaf7af2f4aa2e9fed0edb2cbaca98b737eebe.patch";
       hash = "sha256-GeowBwspGAmrjALaIgEgSR9uUuClKAkS/cwZ2FHltl4=";
     })
+    (fetchpatch {
+      name = "taglib-CVE-2023-47466.patch";
+      url = "https://github.com/taglib/taglib/commit/dfa33bec0806cbb45785accb8cc6c2048a7d40cf.patch";
+      hash = "sha256-2mPy7cy0sOzse8AjPCk22Ln9ox40RqzmLae1KYlyjPQ=";
+      includes = [ "taglib/riff/rifffile.cpp" ];
+    })
   ];
 
   strictDeps = true;
