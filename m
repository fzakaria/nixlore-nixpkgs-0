From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] bird2: 2.20.0 -> 2.20.1
Date: Tue, 01 Dec 2026 02:06:03 +0000
Message-ID: <595906.patch.8a0e90924a73@nixpkgs.nixlore.dev>
In-Reply-To: <595906@nixpkgs.nixlore.dev>
References: <595906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595906/commits/8a0e90924a73658b63f6b595fd370d1c566d8a8f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.nic.cz/labs/bird/-/blob/v2.20.1/NEWS
(cherry picked from commit f04db78bb0970d3ab466cef1c3805ebc1854643f)
---
 pkgs/by-name/bi/bird2/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/bird2/package.nix b/pkgs/by-name/bi/bird2/package.nix
index 5679fba3f3e3..4dd6052ea05a 100644
--- a/pkgs/by-name/bi/bird2/package.nix
+++ b/pkgs/by-name/bi/bird2/package.nix
@@ -12,14 +12,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bird";
-  version = "2.20.0";
+  version = "2.20.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitLab {
     domain = "gitlab.nic.cz";
     owner = "labs";
     repo = "bird";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8bezmLbiX0PFk2UEWe1vyovXjBGH26gqbTZJDQqCsFU=";
+    hash = "sha256-lq+LKFmXKhRuYREXHAn6NPb5TLri1Oy3pKxA2RWSgR8=";
   };
 
   nativeBuildInputs = [
@@ -44,12 +47,16 @@ stdenv.mkDerivation (finalAttrs: {
     "--runstatedir=/run/bird"
   ];
 
+  enableParallelBuilding = true;
+
+  doCheck = true;
+
   passthru.tests = nixosTests.bird2;
 
   meta = {
     changelog = "https://gitlab.nic.cz/labs/bird/-/blob/v${finalAttrs.version}/NEWS";
     description = "BIRD Internet Routing Daemon";
-    homepage = "https://bird.network.cz";
+    homepage = "https://bird.nic.cz/";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ herbetom ];
     platforms = lib.platforms.linux;
