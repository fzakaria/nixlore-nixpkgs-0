From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.setuptools-rust: adjust setupHook inclusion condition
Date: Thu, 22 Jan 2026 18:17:36 +0000
Message-ID: <480005.c3785969185@nixpkgs.nixlore.dev>
In-Reply-To: <480005@nixpkgs.nixlore.dev>
References: <480005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480005#issuecomment-3785969185
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This fixes https://github.com/NixOS/nixpkgs/issues/480467 though I can't say I understand why;

https://github.com/NixOS/nixpkgs/issues/476822 is the "real" issue here. e.g., the other fix for https://github.com/NixOS/nixpkgs/issues/480467 was to just axe the custom splicing logic from python packages and let `lib.mkScopeWithSplicing` do its job:

```diff
diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 13ede05bf2b7..ec88d1e72703 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -171,10 +171,9 @@ let
         attr:
         let
           python = attr.override (
-            inputs'
-            // {
+           {
               self = python;
-              __splices = splices;
             }
           );
         in
```
