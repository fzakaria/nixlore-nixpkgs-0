From: "Thomas Gerbet" <thomas.gerbet@enalean.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuleap-cli: 1.1.0 -> 1.2.0
Date: Thu, 28 Aug 2025 14:35:49 +0000
Message-ID: <437932.patch.1104130607d3@nixpkgs.nixlore.dev>
In-Reply-To: <437932@nixpkgs.nixlore.dev>
References: <437932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437932/commits/1104130607d356a66a33c98571891e31c6f735e2
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
https://gitlab.com/csgroup-oss/tuleap-cli/-/releases/1.2.0
---
 pkgs/by-name/tu/tuleap-cli/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/tu/tuleap-cli/package.nix b/pkgs/by-name/tu/tuleap-cli/package.nix
index daffbbda7cce..a7a0a5ecd5ee 100644
--- a/pkgs/by-name/tu/tuleap-cli/package.nix
+++ b/pkgs/by-name/tu/tuleap-cli/package.nix
@@ -3,20 +3,21 @@
   buildGoModule,
   fetchFromGitLab,
   installShellFiles,
+  stdenv,
 }:
 
 buildGoModule rec {
   pname = "tuleap-cli";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitLab {
     owner = "csgroup-oss";
     repo = "tuleap-cli";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-hL0mGWXzvHYFc8u4RXCDys3Fe/cgsGljfhSkPAjzt4o=";
+    tag = version;
+    hash = "sha256-qiQnu167BIF+LzwahheBE0KwxFmRcahdU7quTpPtEEk=";
   };
 
-  vendorHash = "sha256-N9Hmxw/70Cgc790AVRn7lmuhMtDhI94CTUlqHU4VbaY=";
+  vendorHash = "sha256-cO7+wG4uAd9e6n/KWQPYepixNmXBbuBxagT82hcbcIo=";
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -27,7 +28,7 @@ buildGoModule rec {
 
   subPackages = [ "." ];
 
-  postInstall = ''
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd tuleap-cli \
       --bash <($out/bin/tuleap-cli -s tuleap.example.com completion bash) \
       --fish <($out/bin/tuleap-cli -s tuleap.example.com completion fish) \
