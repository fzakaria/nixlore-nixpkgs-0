From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libaec: switch source to github
Date: Tue, 02 Jun 2026 08:50:11 +0000
Message-ID: <527056.patch.010411ad771c@nixpkgs.nixlore.dev>
In-Reply-To: <527056@nixpkgs.nixlore.dev>
References: <527056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527056/commits/010411ad771c834a5b627b4b74d1581f950bf745
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old source, https://gitlab.dkrz.de/k202009/libaec, is now a redirect
to https://gitlab.dkrz.de/dkrz-sw/libaec, and the top of this README
links to https://github.com/Deutsches-Klimarechenzentrum/libaec as the
source before the GitLab. Additionally, pull requests are being made on
GitHub (https://github.com/Deutsches-Klimarechenzentrum/libaec/pulls)
and commits seem to be mirrored to GitLab. Thus, it seems like the
GitHub is now the primary development repository, so we fetch the source
from there instead.

(cherry picked from commit 5e77f648880ea9bd450b073c16b076f097bf27c4)
---
 pkgs/by-name/li/libaec/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libaec/package.nix b/pkgs/by-name/li/libaec/package.nix
index 9c1c5edd8b93..3afa23d2b68c 100644
--- a/pkgs/by-name/li/libaec/package.nix
+++ b/pkgs/by-name/li/libaec/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitLab,
+  fetchFromGitHub,
   cmake,
 }:
 
@@ -9,9 +9,8 @@ stdenv.mkDerivation rec {
   pname = "libaec";
   version = "1.1.6";
 
-  src = fetchFromGitLab {
-    domain = "gitlab.dkrz.de";
-    owner = "k202009";
+  src = fetchFromGitHub {
+    owner = "Deutsches-Klimarechenzentrum";
     repo = "libaec";
     rev = "v${version}";
     sha256 = "sha256-cxDP+JNwokxgzH9hO2zw+rIcz8XG7E8ujbAbWpgUEW8=";
@@ -24,7 +23,8 @@ stdenv.mkDerivation rec {
   doCheck = true;
 
   meta = {
-    homepage = "https://gitlab.dkrz.de/k202009/libaec";
+    changelog = "https://github.com/Deutsches-Klimarechenzentrum/libaec/blob/v${version}/CHANGELOG.md";
+    homepage = "https://github.com/Deutsches-Klimarechenzentrum/libaec";
     description = "Adaptive Entropy Coding library";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ tbenst ];
