From: "tjswysqh-afk" <225861314+tjswysqh-afk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/tests/rosec: cover packaged providers
Date: Sun, 22 Nov 2026 09:09:04 +0000
Message-ID: <591653.patch.b94a52a94ce4@nixpkgs.nixlore.dev>
In-Reply-To: <591653@nixpkgs.nixlore.dev>
References: <591653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591653/commits/b94a52a94ce45dc7b00a07231261cdd8263f2680
X-GitHub-Login: tjswysqh-afk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Grok grok-4.7
---
 nixos/tests/rosec.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/tests/rosec.nix b/nixos/tests/rosec.nix
index d1c844c053f6..8b9429ba917c 100644
--- a/nixos/tests/rosec.nix
+++ b/nixos/tests/rosec.nix
@@ -26,6 +26,7 @@ in
 
       services.rosec = {
         enable = true;
+        package = pkgs.rosecFull;
         pam.enable = true;
       };
 
@@ -71,6 +72,13 @@ in
           assert "Active: active (running)" in output
           machine.succeed("su - alice -c 'busctl --user list | grep -q org.freedesktop.impl.portal.desktop.rosec'")
 
+      with subtest("source-built WASM providers are trusted by package digest"):
+          kinds = machine.succeed("su - alice -c 'rosec provider kinds'")
+          assert "bitwarden-pm" in kinds, kinds
+          validated = machine.succeed("su - alice -c 'rosec provider validate'")
+          assert "bitwarden-pm" in validated, validated
+          assert "embedded package hashes" in validated, validated
+
       with subtest("PAM is configured with pam_rosec"):
           login_pam = machine.succeed("cat /etc/pam.d/login")
 
