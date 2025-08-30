From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: fix withCFlags when NIX_CFLAGS_COMPILE exists outside of env
Date: Sat, 30 Aug 2025 19:52:35 +0000
Message-ID: <438709.patch.a4d7c395b555@nixpkgs.nixlore.dev>
In-Reply-To: <438709@nixpkgs.nixlore.dev>
References: <438709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438709/commits/a4d7c395b555c2e644a2bc3108de9da6176c8fa2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

error: The `env` attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping:
 - NIX_CFLAGS_COMPILE: in `env`: " -O2 -pipe"; in derivation arguments: null
---
 pkgs/stdenv/adapters.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index fcfc01d7f890..7790f9ceef47 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -417,11 +417,19 @@ rec {
   withCFlags =
     compilerFlags: stdenv:
     stdenv.override (old: {
-      mkDerivationFromStdenv = extendMkDerivationArgs old (args: {
-        env = (args.env or { }) // {
-          NIX_CFLAGS_COMPILE = toString (args.env.NIX_CFLAGS_COMPILE or "") + " ${toString compilerFlags}";
-        };
-      });
+      mkDerivationFromStdenv = extendMkDerivationArgs old (
+        args:
+        if lib.hasAttr "env" args then
+          {
+            env = (args.env or { }) // {
+              NIX_CFLAGS_COMPILE = toString (args.env.NIX_CFLAGS_COMPILE or "") + " ${toString compilerFlags}";
+            };
+          }
+        else
+          {
+            NIX_CFLAGS_COMPILE = toString (args.NIX_CFLAGS_COMPILE or "") + " ${toString compilerFlags}";
+          }
+      );
     });
 
   withDefaultHardeningFlags =
