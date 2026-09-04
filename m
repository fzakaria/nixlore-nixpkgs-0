From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-twirp_swagger: drop
Date: Fri, 04 Sep 2026 08:07:51 +0000
Message-ID: <559794.patch.9789e1db1b65@nixpkgs.nixlore.dev>
In-Reply-To: <559794@nixpkgs.nixlore.dev>
References: <559794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559794/commits/9789e1db1b6524539d1621c3bf15bb2bf80f33ae
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream archived it in favor of twirp-swagger-gen: https://github.com/elliots/protoc-gen-twirp_swagger
---
 .../pr/protoc-gen-twirp_swagger/package.nix   | 29 -------------------
 1 file changed, 29 deletions(-)
 delete mode 100644 pkgs/by-name/pr/protoc-gen-twirp_swagger/package.nix

diff --git a/pkgs/by-name/pr/protoc-gen-twirp_swagger/package.nix b/pkgs/by-name/pr/protoc-gen-twirp_swagger/package.nix
deleted file mode 100644
index 41ca963090f1..000000000000
--- a/pkgs/by-name/pr/protoc-gen-twirp_swagger/package.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule {
-  pname = "protoc-gen-twirp_swagger";
-  version = "0-unstable-2021-03-29";
-
-  src = fetchFromGitHub {
-    owner = "elliots";
-    repo = "protoc-gen-twirp_swagger";
-    rev = "f21ef47d69e37c1602a7fb26146de05c092d30b6";
-    sha256 = "sha256-uHU15NbHK7SYgNS3VK21H/OqDo/JyyTZdXw3i9lsgLY=";
-  };
-
-  vendorHash = "sha256-g0+9l83Fc0XPzsZAKjLBrjD+tv2+Fot57hcilqAhOZk=";
-
-  subPackages = [ "." ];
-
-  meta = {
-    description = "Swagger generator for twirp";
-    mainProgram = "protoc-gen-twirp_swagger";
-    homepage = "https://github.com/elliots/protoc-gen-twirp_swagger";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ jojosch ];
-  };
-}
