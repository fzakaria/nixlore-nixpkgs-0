From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-outline: adopt modern best practices
Date: Sat, 17 Jan 2026 08:40:09 +0000
Message-ID: <480955.patch.7a370686b3a6@nixpkgs.nixlore.dev>
In-Reply-To: <480955@nixpkgs.nixlore.dev>
References: <480955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480955/commits/7a370686b3a69e20dfea936b8500722c67f90391
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use finalAttrs pattern
- Replace sha256 with hash
- Add ldflags for binary stripping
- Add nix-update-script for easier updates
- Add changelog URL to meta
---
 pkgs/by-name/go/go-outline/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-outline/package.nix b/pkgs/by-name/go/go-outline/package.nix
index 436497a1a6aa..c9de68b02626 100644
--- a/pkgs/by-name/go/go-outline/package.nix
+++ b/pkgs/by-name/go/go-outline/package.nix
@@ -2,9 +2,10 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
-buildGoModule {
+buildGoModule (finalAttrs: {
   pname = "go-outline";
   version = "unstable-2021-06-08";
 
@@ -12,16 +13,27 @@ buildGoModule {
     owner = "ramya-rao-a";
     repo = "go-outline";
     rev = "9736a4bde949f321d201e5eaa5ae2bcde011bf00";
-    sha256 = "sha256-5ns6n1UO9kRSw8iio4dmJDncsyvFeN01bjxHxQ9Fae4=";
+    hash = "sha256-5ns6n1UO9kRSw8iio4dmJDncsyvFeN01bjxHxQ9Fae4=";
   };
 
   vendorHash = "sha256-jYYtSXdJd2eUc80UfwRRMPcX6tFiXE3LbxV3NAdKVKE=";
 
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  # go-outline doesn't support --version
+  doInstallCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Utility to extract JSON representation of declarations from a Go source file";
     mainProgram = "go-outline";
     homepage = "https://github.com/ramya-rao-a/go-outline";
+    changelog = "https://github.com/ramya-rao-a/go-outline/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     maintainers = with lib.maintainers; [ vdemeester ];
     license = lib.licenses.mit;
   };
-}
+})
