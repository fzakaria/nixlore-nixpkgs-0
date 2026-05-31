From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tm: fix build
Date: Sun, 31 May 2026 22:54:47 +0000
Message-ID: <526533.patch.76b1e11105a5@nixpkgs.nixlore.dev>
In-Reply-To: <526533@nixpkgs.nixlore.dev>
References: <526533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526533/commits/76b1e11105a5e7707f1f736c4f4157f886ac5038
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tm/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/tm/tm/package.nix b/pkgs/by-name/tm/tm/package.nix
index 740e6e175892..f9388d74e6ff 100644
--- a/pkgs/by-name/tm/tm/package.nix
+++ b/pkgs/by-name/tm/tm/package.nix
@@ -22,6 +22,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     sed -i 's@/usr/bin/install@install@g ; s/gcc/cc/g' Makefile
+
+    substituteInPlace main.h \
+      --replace-fail "void install_signal_forwarders()" "void install_signal_forwarders(int _child)"
+    substituteInPlace filter.h \
+      --replace-fail "struct FFilter *new_ftildes()" "struct FFilter *new_ftildes(char *p)"
+    substituteInPlace client.c \
+      --replace-fail "ff = new_ftildes()" "ff = new_ftildes(NULL)"
   '';
 
   meta = {
