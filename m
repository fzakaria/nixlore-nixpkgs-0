From: =?utf-8?q?Fausto_N=C3=BA=C3=B1ez_Alberro?= <fausto.nunez@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinentry-kwallet: init at 3.03
Date: Wed, 16 Jul 2025 11:11:00 +0000
Message-ID: <425755.patch.cff95ae49e5e@nixpkgs.nixlore.dev>
In-Reply-To: <425755@nixpkgs.nixlore.dev>
References: <425755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425755/commits/cff95ae49e5ec3296fe2f670e1a1c4ba2423e703
X-GitHub-Login: fnune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pinentry-kwallet is a pinentry program for GnuPG that uses KWallet to store passphrases. This allows automatically unlocking GnuPG keys on login. This package is a thin wrapper that symlinks to the pinentry-kwallet binary in the kwalletcli package to make it compatible with the `programs.gnupg.agent.pinentryPackage` option in NixOS.
---
 pkgs/by-name/pi/pinentry-kwallet/package.nix | 25 ++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/pi/pinentry-kwallet/package.nix

diff --git a/pkgs/by-name/pi/pinentry-kwallet/package.nix b/pkgs/by-name/pi/pinentry-kwallet/package.nix
new file mode 100644
index 000000000000..33d9e0c8d3e4
--- /dev/null
+++ b/pkgs/by-name/pi/pinentry-kwallet/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  runCommandLocal,
+  kwalletcli,
+}:
+let
+  bin = "pinentry-kwallet";
+  bin' = lib.getExe' kwalletcli bin;
+in
+runCommandLocal bin
+  {
+    pname = "pinentry-kwallet";
+    inherit (kwalletcli) version;
+    meta = {
+      description = "Pinentry program for GnuPG that uses KWallet to store passphrases";
+      # Note: this meta value is why another package is required. The module will execute the mainProgram as pinentry.
+      mainProgram = bin;
+      inherit (kwalletcli.meta) homepage license maintainers;
+    };
+  }
+  ''
+    mkdir -p $out/bin
+    test -e ${bin'}
+    ln -s ${bin'} $out/bin/${bin}
+  ''
