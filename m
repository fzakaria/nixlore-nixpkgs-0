From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yeswiki: 4.4.2 -> 4.6.7
Date: Sun, 13 Sep 2026 21:08:04 +0000
Message-ID: <563009.patch.f6ccbc892e1b@nixpkgs.nixlore.dev>
In-Reply-To: <563009@nixpkgs.nixlore.dev>
References: <563009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563009/commits/f6ccbc892e1b39a4c56cc86ca182f8772a1839d2
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://redirect.github.com/YesWiki/yeswiki/releases/tag/v4.6.7

Addresses #529816, #552190 and #560162.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
(cherry picked from commit f3f4c19a4d358c7c817d03cfefba1bfe7d564fe2)
---
 pkgs/by-name/ye/yeswiki/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ye/yeswiki/package.nix b/pkgs/by-name/ye/yeswiki/package.nix
index 6dd92d78f53f..f79583e0a8df 100644
--- a/pkgs/by-name/ye/yeswiki/package.nix
+++ b/pkgs/by-name/ye/yeswiki/package.nix
@@ -4,15 +4,16 @@
   unzip,
 }:
 let
-  version = "4.4.2";
+  version = "4.6.7";
 in
 stdenv.mkDerivation {
   pname = "yeswiki";
   inherit version;
 
+  # The release archive contains the bundled PHP and JavaScript dependencies.
   src = fetchurl {
-    url = "https://repository.yeswiki.net/doryphore/yeswiki-doryphore-${version}.zip";
-    hash = "sha256-TNiVBragEnLkMTu/Op6sCFsk9wWXUQ2GUPqmWgPV/vk=";
+    url = "https://github.com/YesWiki/yeswiki/releases/download/v${version}/yeswiki-v${version}.zip";
+    hash = "sha256-QgF08amdCh4q3E3/wat4e/KhIWMtBTkFJzT3p5m61FU=";
   };
 
   nativeBuildInputs = [
