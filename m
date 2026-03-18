From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nix-scheduler-hook: add updateScript
Date: Wed, 18 Mar 2026 13:15:31 +0000
Message-ID: <501018.patch.04e79caaf1e8@nixpkgs.nixlore.dev>
In-Reply-To: <501018@nixpkgs.nixlore.dev>
References: <501018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501018/commits/04e79caaf1e83a0a86c5e6ec4922887755cc431b
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/by-name/ni/nix-scheduler-hook/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ni/nix-scheduler-hook/package.nix b/pkgs/by-name/ni/nix-scheduler-hook/package.nix
index 2629690dab9a..5f44c327a4dd 100644
--- a/pkgs/by-name/ni/nix-scheduler-hook/package.nix
+++ b/pkgs/by-name/ni/nix-scheduler-hook/package.nix
@@ -13,6 +13,7 @@
   openpbs,
   symlinkJoin,
   slurm,
+  gitUpdater,
 }:
 let
   restclient-cpp = fetchFromGitHub {
@@ -73,6 +74,12 @@ stdenv.mkDerivation rec {
     mv subprojects/restclient-cpp/librestclient_cpp.so!(*p) $out/lib
   '';
 
+  passthru = {
+    updateScript = gitUpdater {
+      rev-prefix = "v";
+    };
+  };
+
   meta = {
     description = "Nix build hook that forwards builds to job schedulers";
     homepage = "https://github.com/lisanna-dettwyler/nix-scheduler-hook";
