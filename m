From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird: fix gnupg integration on darwin
Date: Wed, 02 Dec 2026 16:53:36 +0000
Message-ID: <596707.patch.7a9214de7272@nixpkgs.nixlore.dev>
In-Reply-To: <596707@nixpkgs.nixlore.dev>
References: <596707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596707/commits/7a9214de7272011ab25515397ee830511dc0f13b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit af4e2689ab45fb6963ee99b423ff4f0118ecb51c)
---
 .../networking/mailreaders/thunderbird/wrapper.nix         | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix b/pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix
index 44f43d6ecca3..79fa939872f8 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix
@@ -1,6 +1,7 @@
 # nixpkgs-update: no auto update
 {
   lib,
+  stdenv,
   wrapFirefox,
   gpgme,
   gnupg,
@@ -26,10 +27,12 @@ browser: args:
     # and GPG keys set up; instructions with pictures at:
     # https://anweshadas.in/how-to-use-yubikey-or-any-gpg-smartcard-in-thunderbird-78/
     # For that to work out of the box, it requires `gnupg` on PATH and
-    # `gpgme` in `LD_LIBRARY_PATH`; we do this below.
+    # `gpgme` in the platform dynamic library search path.
     buildCommand = old.buildCommand + ''
       wrapProgram "$executablePath" \
-        --prefix LD_LIBRARY_PATH ':' "${lib.makeLibraryPath [ gpgme ]}" \
+        --prefix ${
+          if stdenv.hostPlatform.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH"
+        } ':' "${lib.makeLibraryPath [ gpgme ]}" \
         --prefix PATH ':' "${lib.makeBinPath [ gnupg ]}"
     '';
   })
