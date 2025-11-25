From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olivetin: 2025.11.11 -> 2025.11.25
Date: Tue, 25 Nov 2025 18:09:29 +0000
Message-ID: <465010.patch.4d2968924057@nixpkgs.nixlore.dev>
In-Reply-To: <465010@nixpkgs.nixlore.dev>
References: <465010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465010/commits/4d29689240572958d1a99f74588ddf0eebc870be
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/OliveTin/OliveTin/releases/tag/2025.11.25
Diff: https://github.com/OliveTin/OliveTin/compare/2025.11.11...2025.11.25
(cherry picked from commit d9cd6390fe15f45b31ff494f4b2d6787348235f7)
---
 pkgs/by-name/ol/olivetin/package.nix         |  8 ++++---
 pkgs/by-name/ol/olivetin/update-go-sum.patch | 24 ++++++++++++++++++++
 2 files changed, 29 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/ol/olivetin/update-go-sum.patch

diff --git a/pkgs/by-name/ol/olivetin/package.nix b/pkgs/by-name/ol/olivetin/package.nix
index dbaee9acdd8f..764b66fd36fa 100644
--- a/pkgs/by-name/ol/olivetin/package.nix
+++ b/pkgs/by-name/ol/olivetin/package.nix
@@ -86,18 +86,20 @@ buildGoModule (
 
   {
     pname = "olivetin";
-    version = "2025.11.11";
+    version = "2025.11.25";
 
     src = fetchFromGitHub {
       owner = "OliveTin";
       repo = "OliveTin";
       tag = finalAttrs.version;
-      hash = "sha256-dyApBkhtlPu3TjgjrTu0sY9VqMzMJc+kbGaylwtUCv4=";
+      hash = "sha256-HQLInEVXowWpDaSW/4bduUMdYsvQ0Rju1Rl2l9jupYA=";
     };
 
+    patches = [ ./update-go-sum.patch ];
+
     modRoot = "service";
 
-    vendorHash = "sha256-1vZCQBc/J3E/QRS8Bkfc1exDZJIn9739/gyPrpQpiHI=";
+    vendorHash = "sha256-xSroaS6fwHrQ0s09uD3bkBZWWxbIndiOGL2JPvKzC6E=";
 
     ldflags = [
       "-s"
diff --git a/pkgs/by-name/ol/olivetin/update-go-sum.patch b/pkgs/by-name/ol/olivetin/update-go-sum.patch
new file mode 100644
index 000000000000..d800f8176d88
--- /dev/null
+++ b/pkgs/by-name/ol/olivetin/update-go-sum.patch
@@ -0,0 +1,24 @@
+From 782cb39078967f1ad33dac1518c5a5b0e9f200c9 Mon Sep 17 00:00:00 2001
+From: Defelo <mail@defelo.de>
+Date: Tue, 25 Nov 2025 17:42:18 +0100
+Subject: [PATCH 1/1] update go.sum
+
+---
+ service/go.sum | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/service/go.sum b/service/go.sum
+index ef8dc72..89b4c1f 100644
+--- a/service/go.sum
++++ b/service/go.sum
+@@ -349,6 +349,7 @@ github.com/stretchr/testify v1.8.0/go.mod h1:yNjHg4UonilssWZ8iaSj1OCr/vHnekPRkoO
+ github.com/stretchr/testify v1.8.1/go.mod h1:w2LPCIKwWwSfY2zedu0+kehJoqGctiVI29o6fzry7u4=
+ github.com/stretchr/testify v1.10.0 h1:Xv5erBjTwe/5IxqUQTdXv5kgmIvbHo3QQyRwhJsOfJA=
+ github.com/stretchr/testify v1.10.0/go.mod h1:r2ic/lqez/lEtzL7wO/rwa5dbSLXVDPFyf8C91i36aY=
++github.com/stretchr/testify v1.11.1 h1:7s2iGBzp5EwR7/aIZr8ao5+dra3wiQyKjjFuvgVKu7U=
+ github.com/stretchr/testify v1.11.1/go.mod h1:wZwfW3scLgRK+23gO65QZefKpKQRnfz6sD981Nm4B6U=
+ github.com/subosito/gotenv v1.6.0 h1:9NlTDc1FTs4qu0DDq7AEtTPNw6SVm7uBMsUCUjABIf8=
+ github.com/subosito/gotenv v1.6.0/go.mod h1:Dk4QP5c2W3ibzajGcXpNraDfq2IrhjMIvMSWPKKo0FU=
+-- 
+2.51.2
+
