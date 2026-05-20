From: =?utf-8?q?Andr=C3=A9_Lima?= <me@limwa.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] systemd: add xdg autostart tests to passthru.tests
Date: Wed, 20 May 2026 19:13:57 +0000
Message-ID: <522341.patch.8a2287027e15@nixpkgs.nixlore.dev>
In-Reply-To: <522341@nixpkgs.nixlore.dev>
References: <522341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522341/commits/8a2287027e15ee81983a87f975ac9b3bf0e2969f
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 09e87bf7be83..0732d7f7cb2f 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -784,6 +784,12 @@ stdenv.mkDerivation (finalAttrs: {
           systemd-repart-factory-reset
           ;
       }
+      // {
+        inherit (prefixTests "systemd-xdg-autostart")
+          systemd-xdg-autostart-basic
+          systemd-xdg-autostart-in-system-environment
+          ;
+      }
       // {
         inherit (nixosTests)
           simple-vm
