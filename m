From: "Michael Adler" <therisen06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notmuch-mailmover: 0.7.1 -> 0.8.0
Date: Tue, 06 Oct 2026 14:14:34 +0000
Message-ID: <570898.patch.727b86e0903f@nixpkgs.nixlore.dev>
In-Reply-To: <570898@nixpkgs.nixlore.dev>
References: <570898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570898/commits/727b86e0903fc18defa26eaf90482f2747355cf2
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notmuch-mailmover/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/no/notmuch-mailmover/package.nix b/pkgs/by-name/no/notmuch-mailmover/package.nix
index 95037f43ce99..8b7fbad73cc7 100644
--- a/pkgs/by-name/no/notmuch-mailmover/package.nix
+++ b/pkgs/by-name/no/notmuch-mailmover/package.nix
@@ -10,16 +10,18 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "notmuch-mailmover";
-  version = "0.7.1";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "michaeladler";
     repo = "notmuch-mailmover";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-fJljqNSPLM1JiyeGMNvub/4wk5L9+lVTqtgCdoe7S88=";
+    hash = "sha256-HbWiWoCVyYW2tgu0V3ysB27oUQx2EQNQUPg6ZjA3QjQ=";
   };
 
-  cargoHash = "sha256-PeSlErwGBCZECYoWqmJrlRY7peNNY7c/wxd6R09uUz4=";
+  cargoHash = "sha256-E3t7aWatRIc7pjLX6T8L8sNloz5H0qsTBOpKPvXbwEo=";
+
+  env.RUST_LOG = "info"; # needed for integration tests
 
   nativeBuildInputs = [
     installShellFiles
@@ -31,8 +33,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     lua5_4
   ];
 
+  nativeCheckInputs = [
+    notmuch
+  ];
+
   postInstall = ''
-    installManPage share/notmuch-mailmover.1.gz
+    installManPage share/notmuch-mailmover.1
 
     mkdir -p $out/share/notmuch-mailmover
     cp -dR example $out/share/notmuch-mailmover/
