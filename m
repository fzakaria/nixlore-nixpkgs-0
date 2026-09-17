From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kuma: 2.12.3 -> 2.14.4
Date: Thu, 17 Sep 2026 16:15:42 +0000
Message-ID: <564272.patch.f94d74f07247@nixpkgs.nixlore.dev>
In-Reply-To: <564272@nixpkgs.nixlore.dev>
References: <564272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564272/commits/f94d74f072470b6f01e63a53169b6f30f3af7340
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-52724.

https://redirect.github.com/kumahq/kuma/releases/tag/v2.14.4

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
---
 pkgs/by-name/ku/kuma/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ku/kuma/package.nix b/pkgs/by-name/ku/kuma/package.nix
index 38458ff7813a..b5296d479b5c 100644
--- a/pkgs/by-name/ku/kuma/package.nix
+++ b/pkgs/by-name/ku/kuma/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  buildGoModule,
+  buildGo127Module,
   coredns,
   installShellFiles,
   isFull ? true,
@@ -15,19 +15,19 @@
   ],
 }:
 
-buildGoModule rec {
+buildGo127Module rec {
   inherit pname;
-  version = "2.12.3";
+  version = "2.14.4";
   tags = lib.optionals enableGateway [ "gateway" ];
 
   src = fetchFromGitHub {
     owner = "kumahq";
     repo = "kuma";
-    tag = version;
-    hash = "sha256-C/q3fCcMMnqjXeoO/t/YOKHLq8HDNfF+x75nCcjwwvE=";
+    tag = "v${version}";
+    hash = "sha256-bbksijrOdruF/ZHaxS16aEnm0dKo2XoReIkOfFGngeM=";
   };
 
-  vendorHash = "sha256-KgZYKopW+FOdwBIGxa2RLiEbefZ/1vAhcsWtcYhgdFs=";
+  vendorHash = "sha256-kzUD5WK95NBOtW0jSQ+gXLjVzUyr2u7kOneqAHCGZJc=";
 
   # no test files
   doCheck = false;
@@ -55,13 +55,13 @@ buildGoModule rec {
 
   ldflags =
     let
-      prefix = "github.com/kumahq/kuma/pkg/version";
+      prefix = "github.com/kumahq/kuma/v2/pkg/version";
     in
     [
       "-s"
       "-w"
       "-X ${prefix}.version=${version}"
-      "-X ${prefix}.gitTag=${version}"
+      "-X ${prefix}.gitTag=v${version}"
       "-X ${prefix}.gitCommit=${version}"
       "-X ${prefix}.buildDate=${version}"
     ];
@@ -69,7 +69,7 @@ buildGoModule rec {
   meta = {
     description = "Service mesh controller";
     homepage = "https://kuma.io/";
-    changelog = "https://github.com/kumahq/kuma/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/kumahq/kuma/releases/tag/v${version}";
     license = lib.licenses.asl20;
   };
 }
