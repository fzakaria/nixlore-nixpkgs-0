From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libuv: fix tests on i686
Date: Fri, 09 Oct 2026 05:57:28 +0000
Message-ID: <572013.patch.fe48cf24b828@nixpkgs.nixlore.dev>
In-Reply-To: <572013@nixpkgs.nixlore.dev>
References: <572013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572013/commits/fe48cf24b82867b2793bdf7e78d2e55730941592
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libuv/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/li/libuv/package.nix b/pkgs/by-name/li/libuv/package.nix
index d35e64ead13e..d98329762e23 100644
--- a/pkgs/by-name/li/libuv/package.nix
+++ b/pkgs/by-name/li/libuv/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   autoconf,
   automake,
   darwin,
@@ -34,6 +35,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-AC1LS6PfieP8IjGhoIwm0WcLNIsUgULyP7V4HuvSqbg=";
   };
 
+  patches = lib.optionals stdenv.hostPlatform.isi686 [
+    # test: fix i386 sizeof and platform_output
+    # https://github.com/libuv/libuv/pull/5318
+    (fetchpatch {
+      url = "https://github.com/libuv/libuv/commit/ae6475b807818a35d88ff09ad0a949489415d222.patch";
+      excludes = [ ".github/*" ];
+      hash = "sha256-4x6dwmx6cdRqLIWyak4C1X425DqorTP7RLRz526/iMk=";
+    })
+  ];
+
   outputs = [
     "out"
     "dev"
