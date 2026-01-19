From: "edef" <edef@anthropic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tini: fix build with musl libc 1.2.5
Date: Mon, 19 Jan 2026 20:52:36 +0000
Message-ID: <481755.patch.a2d4157aaabb@nixpkgs.nixlore.dev>
In-Reply-To: <481755@nixpkgs.nixlore.dev>
References: <481755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481755/commits/a2d4157aaabb18aa8c5c9aa1cb58596c83d65602
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Include libgen.h for POSIX basename(), which musl 1.2.5 removed from
string.h.

(cherry picked from commit 2e228f79c4fa918fd96a7ae024ff95ab247ff5b1)
---
 pkgs/by-name/ti/tini/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ti/tini/package.nix b/pkgs/by-name/ti/tini/package.nix
index e9e225bed90c..1d5258134f15 100644
--- a/pkgs/by-name/ti/tini/package.nix
+++ b/pkgs/by-name/ti/tini/package.nix
@@ -27,6 +27,10 @@ stdenv.mkDerivation rec {
       url = "https://github.com/krallin/tini/commit/071c715e376e9ee0ac1a196fe8c38bcb61ad385c.patch";
       hash = "sha256-idnYcVuhCXQuhFSqcrNjbCLhR4HNlv8QonrtBqEbo3A=";
     })
+    (fetchpatch {
+      url = "https://github.com/krallin/tini/commit/924c4bd6028457188942ecbfdc75e6a343fa9395.patch";
+      hash = "sha256-i6xcf+qpjD+7ZQY3ueiDaxO4+UA2LutLCZLNmT+ji1s=";
+    })
   ];
 
   postPatch = "sed -i /tini-static/d CMakeLists.txt";
