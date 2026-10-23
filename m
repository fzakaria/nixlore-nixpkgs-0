From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bintools-wrapper: use ldflags from dev output if staticLibsInDev is true
Date: Fri, 23 Oct 2026 05:04:22 +0000
Message-ID: <577666.patch.62a41724e3ef@nixpkgs.nixlore.dev>
In-Reply-To: <577666@nixpkgs.nixlore.dev>
References: <577666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577666/commits/62a41724e3efff9f92fc0cdfca92cb82579f5d5b
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/bintools-wrapper/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 69dc6afc9f93..81890032b3bc 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -293,6 +293,9 @@ stdenvNoCC.mkDerivation {
         echo "${libc_lib}" > $out/nix-support/orig-libc
         echo "${libc_dev}" > $out/nix-support/orig-libc-dev
       ''
+      + optionalString (libc.staticLibsInDev or false) ''
+        echo "-L${libc_dev}${libc.libdir or "/lib"}" >> $out/nix-support/libc-ldflags
+      ''
 
       ##
       ## Dynamic linker support
