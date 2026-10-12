From: "MoeLeak" <i@leak.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird: use DYLD_FALLBACK_LIBRARY_PATH for gpgme on darwin
Date: Mon, 12 Oct 2026 14:31:42 +0000
Message-ID: <573219.patch.0a3ce7ddb314@nixpkgs.nixlore.dev>
In-Reply-To: <573219@nixpkgs.nixlore.dev>
References: <573219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573219/commits/0a3ce7ddb314fca09f05c678fc8b27996f7ec443
X-GitHub-Login: moeleak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper prefixes LD_LIBRARY_PATH so Thunderbird can dlopen gpgme for
its external GnuPG fallback, but dyld ignores LD_LIBRARY_PATH, so
libgpgme was never found on Darwin. Use DYLD_FALLBACK_LIBRARY_PATH
there; the Linux wrapper is unchanged.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../networking/mailreaders/thunderbird/wrapper.nix        | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix b/pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix
index 6ecddebe7845..c693b593aa19 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   wrapFirefox,
   gpgme,
   gnupg,
@@ -22,10 +23,13 @@ browser: args:
     # and GPG keys set up; instructions with pictures at:
     # https://anweshadas.in/how-to-use-yubikey-or-any-gpg-smartcard-in-thunderbird-78/
     # For that to work out of the box, it requires `gnupg` on PATH and
-    # `gpgme` in `LD_LIBRARY_PATH`; we do this below.
+    # `gpgme` on the dynamic loader's search path; we do this below.
+    # dyld ignores `LD_LIBRARY_PATH`, so Darwin needs `DYLD_FALLBACK_LIBRARY_PATH`.
     buildCommand = old.buildCommand + ''
       wrapProgram "$executablePath" \
-        --prefix LD_LIBRARY_PATH ':' "${lib.makeLibraryPath [ gpgme ]}" \
+        --prefix ${
+          if stdenv.hostPlatform.isDarwin then "DYLD_FALLBACK_LIBRARY_PATH" else "LD_LIBRARY_PATH"
+        } ':' "${lib.makeLibraryPath [ gpgme ]}" \
         --prefix PATH ':' "${lib.makeBinPath [ gnupg ]}"
     '';
   })
