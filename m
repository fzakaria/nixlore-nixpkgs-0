From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcpflow: 1.6.1 -> 1.6.1-unstable-2026-01-29
Date: Thu, 19 Feb 2026 12:27:21 +0000
Message-ID: <492081.patch.ca29453ac16a@nixpkgs.nixlore.dev>
In-Reply-To: <492081@nixpkgs.nixlore.dev>
References: <492081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492081/commits/ca29453ac16a21d9ce8d7a10263d23f6e4858376
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(upstream-marked as 1.6.2 in source but not tagged yet)

Includes a fix for CVE-2026-25061 a.k.a.
https://github.com/simsong/tcpflow/security/advisories/GHSA-q5q6-frrv-9rj6

Fixes: #488127
(cherry picked from commit c72820c805349850a7f50d39bc14e8f45b7be36e)
---
 pkgs/by-name/tc/tcpflow/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/tc/tcpflow/package.nix b/pkgs/by-name/tc/tcpflow/package.nix
index a528342719b1..2374deb136b2 100644
--- a/pkgs/by-name/tc/tcpflow/package.nix
+++ b/pkgs/by-name/tc/tcpflow/package.nix
@@ -14,13 +14,15 @@
 
 stdenv.mkDerivation rec {
   pname = "tcpflow";
-  version = "1.6.1";
+  version = "1.6.1-unstable-2026-01-29";
 
   src = fetchFromGitHub {
     owner = "simsong";
     repo = "tcpflow";
-    tag = "tcpflow-${version}";
-    sha256 = "0vbm097jhi5n8pg08ia1yhzc225zv9948blb76f4br739l9l22vq";
+    ## Upstream updated the version inside the repository but did not tag
+    # tag = "tcpflow-${finalAttrs.version}";
+    rev = "8d47b53a54da58e9c9b78efed8b379d98c6113e4";
+    hash = "sha256-fGKclipEU/5oAUwUWnyCVAuDjmzdExWC26qgobybz8s=";
     fetchSubmodules = true;
   };
 
@@ -40,10 +42,6 @@ stdenv.mkDerivation rec {
     substituteInPlace bootstrap.sh \
       --replace ".git" "" \
       --replace "/bin/rm" "rm"
-    # Temporary fix for a build error:
-    # https://src.fedoraproject.org/rpms/tcpflow/blob/979e250032b90de2d6b9e5b94b5203d98cccedad/f/tcpflow-1.6.1-format.patch
-    substituteInPlace src/datalink.cpp \
-      --replace 'DEBUG(6)(s.c_str());' 'DEBUG(6) ("%s", s.c_str());'
   '';
 
   preConfigure = "bash ./bootstrap.sh";
