From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _1password-gui: fix bundled executable interpreters and library paths
Date: Tue, 27 Oct 2026 14:11:07 +0000
Message-ID: <579669.patch.dafc1d5dab95@nixpkgs.nixlore.dev>
In-Reply-To: <579669@nixpkgs.nixlore.dev>
References: <579669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579669/commits/dafc1d5dab9595f1b473ea6f8a0a068b0a1bfe75
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The crashpad handler is omitted from ELF patching and cannot load libglib-2.0.so.0, preventing 1Password 8.12.42 from starting. 1Password-Crash-Handler, 1password-mcp, and chrome-sandbox also retain an unpatched interpreter and have no RPATH.

Patch all eight dynamically linked executables using one patchelf call that sets both the interpreter and RPATH.

Built on x86_64-linux and checked interpreter paths and library resolution for all eight executables without launching the application.

Fixes https://github.com/NixOS/nixpkgs/issues/576668

Assisted-by: pi (OpenAI gpt-6.1-sol)
---
 pkgs/by-name/_1/_1password-gui/linux.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/_1/_1password-gui/linux.nix b/pkgs/by-name/_1/_1password-gui/linux.nix
index bd210a83a126..e8e29f1ac520 100644
--- a/pkgs/by-name/_1/_1password-gui/linux.nix
+++ b/pkgs/by-name/_1/_1password-gui/linux.nix
@@ -124,9 +124,11 @@ stdenv.mkDerivation {
       # Icons
       cp -a resources/icons $out/share
 
-      interp="$(cat $NIX_CC/nix-support/dynamic-linker)"
-      patchelf --set-interpreter $interp $out/share/1password/{1password,1Password-BrowserSupport,1Password-LastPass-Exporter,op-ssh-sign}
-      patchelf --set-rpath ${rpath}:$out/share/1password $out/share/1password/{1password,1Password-BrowserSupport,1Password-LastPass-Exporter,op-ssh-sign}
+      interpreter="$(cat $NIX_CC/nix-support/dynamic-linker)"
+      patchelf \
+        --set-interpreter "$interpreter" \
+        --set-rpath "${rpath}:$out/share/1password" \
+        $out/share/1password/{1password,1Password-BrowserSupport,1Password-Crash-Handler,1Password-LastPass-Exporter,1password-mcp,chrome-sandbox,chrome_crashpad_handler,op-ssh-sign}
       for file in $(find $out -type f -name \*.so\* ); do
         patchelf --set-rpath ${rpath}:$out/share/1password $file
       done
