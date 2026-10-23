From: "jaanonim" <mat8mro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svix-cli: 0.21.1 -> 2.8.0
Date: Fri, 23 Oct 2026 10:50:40 +0000
Message-ID: <577757.patch.e763202294d5@nixpkgs.nixlore.dev>
In-Reply-To: <577757@nixpkgs.nixlore.dev>
References: <577757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577757/commits/e763202294d5e7fa887a9e1c8af65677ca30637c
X-GitHub-Login: jaanonim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CLI moved from the now-archived svix/svix-cli Go repository into the svix/svix-webhooks monorepo and was rewritten in Rust.

Changelog: https://github.com/svix/svix-webhooks/releases/tag/v2.8.0

Assisted-by: opencode (deepseek-v4.1-flash-free)
---
 pkgs/by-name/sv/svix-cli/package.nix | 53 +++++++++++++---------------
 1 file changed, 25 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/sv/svix-cli/package.nix b/pkgs/by-name/sv/svix-cli/package.nix
index 8815e66b3ac7..c398e7b2852d 100644
--- a/pkgs/by-name/sv/svix-cli/package.nix
+++ b/pkgs/by-name/sv/svix-cli/package.nix
@@ -1,47 +1,44 @@
 {
   lib,
+  rustPlatform,
   fetchFromGitHub,
-  fetchpatch,
-  buildGoModule,
+  pkg-config,
+  aws-lc,
+  cacert,
 }:
-
-buildGoModule rec {
-  version = "0.21.1";
+rustPlatform.buildRustPackage rec {
   pname = "svix-cli";
-  revision = "v${version}";
+  version = "2.8.0";
 
   src = fetchFromGitHub {
     owner = "svix";
-    repo = "svix-cli";
-    rev = revision;
-    hash = "sha256-bHcxhJs4Nu/hdiftQFZMx4M5iqFtpOzrsvXOgo9NlDc=";
+    repo = "svix-webhooks";
+    rev = "v${version}";
+    hash = "sha256-uMqutf42/clBgDKb67FnSlyexH3SAe7rE1MJAKkZWZg=";
   };
 
-  vendorHash = "sha256-qSzEpxktdAV+mHa+586mKvpclCpXR6sE7HNcPZywd4s=";
+  sourceRoot = "${src.name}/svix-cli";
+
+  cargoHash = "sha256-hDRHsKMAs/5+giGJZcbgeHY2gnA8NoZZKFCcbHmz++4=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ aws-lc ];
 
-  # Increase minimum go version to 1.17 as the build fails with 1.16
-  # due to modules requiring code that was introduced in 1.17
-  # PR submitted upstream: https://github.com/svix/svix-cli/pull/103
-  patches = [
-    (fetchpatch {
-      name = "increase-minimum-go.patch";
-      url = "https://github.com/svix/svix-cli/commit/3c6fc06f72bd7e43165c31019b206ebad175d758.patch";
-      hash = "sha256-OwiyBZ3IZGkvo6zEZY1+XYFrqT+RseqTJ5xwCl3LtVg=";
-    })
-  ];
+  env.AWS_LC_SYS_USE_SYSTEM = true;
 
-  subPackages = [ "." ];
+  nativeCheckInputs = [ cacert ];
 
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/svix/svix-cli/version.Version=v${version}"
-  ];
+  preCheck = ''
+    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
+  '';
 
   meta = {
+    mainProgram = "svix";
     description = "CLI for interacting with the Svix API";
-    homepage = "https://github.com/svix/svix-cli/";
-    license = lib.licenses.gpl3;
+    homepage = "https://github.com/svix/svix-webhooks";
+    changelog = "https://github.com/svix/svix-webhooks/releases/tag/v${version}";
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ techknowlogick ];
   };
 }
