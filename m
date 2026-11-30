From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] bird3: 3.4.0 -> 3.4.1
Date: Mon, 30 Nov 2026 19:18:21 +0000
Message-ID: <595742.patch.4fea73330d7f@nixpkgs.nixlore.dev>
In-Reply-To: <595742@nixpkgs.nixlore.dev>
References: <595742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595742/commits/4fea73330d7ff6d6794115d0b32bffd6d43e5166
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.nic.cz/labs/bird/-/blob/v3.4.1/NEWS
---
 pkgs/by-name/bi/bird3/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bird3/package.nix b/pkgs/by-name/bi/bird3/package.nix
index d5686b029204..077982555a73 100644
--- a/pkgs/by-name/bi/bird3/package.nix
+++ b/pkgs/by-name/bi/bird3/package.nix
@@ -12,14 +12,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bird";
-  version = "3.4.0";
+  version = "3.4.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitLab {
     domain = "gitlab.nic.cz";
     owner = "labs";
     repo = "bird";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FPLQlvl+i81adfphQNssP8ylsNllESFzzCpIfrsNvoo=";
+    hash = "sha256-CRM8bZ+S9Q3LyQFWFE7zvIjn/hZM39Ka1svV92J+AIY=";
   };
 
   nativeBuildInputs = [
@@ -43,6 +46,10 @@ stdenv.mkDerivation (finalAttrs: {
     "--runstatedir=/run/bird"
   ];
 
+  enableParallelBuilding = true;
+
+  doCheck = true;
+
   passthru.tests = nixosTests.bird3;
 
   meta = {
