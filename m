From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dovecot: fix build with gcc15
Date: Wed, 01 Oct 2025 18:05:26 +0000
Message-ID: <447797.patch.295caa12658a@nixpkgs.nixlore.dev>
In-Reply-To: <447797@nixpkgs.nixlore.dev>
References: <447797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447797/commits/295caa12658acfdeb4cb7c176e79e3cff0d62dc8
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add patch from merged upstream commit:
https://github.com/dovecot/core/commit/9f642dd868db6e7401f24e4fb4031b5bdca8aae7
fixing assert in test-data-stack.c

Fixes build failure with gcc15:
```
test-data-stack.c:191: Assert failed: a == b
data-stack buffer interruption ....................................... : FAILED
...
1 / 41563 tests failed
make: *** [Makefile:704: check-recursive] Error 1
```
---
 pkgs/by-name/do/dovecot/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/do/dovecot/package.nix b/pkgs/by-name/do/dovecot/package.nix
index 43773164c394..1dce4874455d 100644
--- a/pkgs/by-name/do/dovecot/package.nix
+++ b/pkgs/by-name/do/dovecot/package.nix
@@ -127,6 +127,12 @@ stdenv.mkDerivation rec {
       url = "https://salsa.debian.org/debian/dovecot/-/raw/debian/1%252.3.19.1+dfsg1-2/debian/patches/Support-openssl-3.0.patch";
       hash = "sha256-PbBB1jIY3jIC8Js1NY93zkV0gISGUq7Nc67Ul5tN7sw=";
     })
+    # Fix build with gcc15
+    (fetchpatch {
+      name = "dovecot-test-data-stack-drop-bogus-assertion.patch";
+      url = "https://github.com/dovecot/core/commit/9f642dd868db6e7401f24e4fb4031b5bdca8aae7.patch";
+      hash = "sha256-dAX80dRqOba9Fkzl11ChYJ6vqcgfkaw/o+TOQKCnnns=";
+    })
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # fix timespec calls
