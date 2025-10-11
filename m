From: "M0streng0" <M0streng0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caido: support for linux-aarch64 and Darwin platforms
Date: Sat, 11 Oct 2025 20:42:36 +0000
Message-ID: <451064.c3393646604@nixpkgs.nixlore.dev>
In-Reply-To: <451064@nixpkgs.nixlore.dev>
References: <451064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451064#issuecomment-3393646604
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell this is due to:
- Nix's default unpack phase doesn't know how to handle _.zip_ files for Darwin (so I need to explicitly provide `unzip`).

This is possibly a solution:

```diff
diff --git a/pkgs/by-name/ca/caido/package.nix b/pkgs/by-name/ca/caido/package.nix
index 69e281ed2d1d..2a2abb603781 100644
--- a/pkgs/by-name/ca/caido/package.nix
+++ b/pkgs/by-name/ca/caido/package.nix
@@ -6,6 +6,7 @@
   makeWrapper,
   autoPatchelfHook,
   undmg,
+  unzip,
   libgcc,
   appVariants ? [ ],
 }:
@@ -146,6 +147,8 @@ let
       stdenv.mkDerivation {
         src = cli;
         inherit pname version;
+
+        nativeBuildInputs = [ unzip ];
         sourceRoot = ".";

         installPhase = ''
```

What do you think?
