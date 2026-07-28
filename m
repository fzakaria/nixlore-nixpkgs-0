From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: 0.45.0 -> 0.47.0
Date: Tue, 28 Jul 2026 13:38:43 +0000
Message-ID: <546637.c5104879065@nixpkgs.nixlore.dev>
In-Reply-To: <546637@nixpkgs.nixlore.dev>
References: <546637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546637#issuecomment-5104879065
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hat about enabling [strictDeps](https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-strictDeps) and [__structuredAttrs](https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-__structuredAttrs)?

I’ve enabled them locally, no issues.
**EDIT**: Not sure if I’ve effectively applied them.
**EDIT 2:** I think I have:

```diff
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
@@ -27,8 +27,12 @@ let
         zigDeps
         ;
 
+      strictDeps = true;
+
        nativeBuildInputs = [ zig ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ xcbuild ];
  
+      __structuredAttrs = true;
+
       env.EMACS_INCLUDE_DIR = "${emacs}/include";
 
       dontSetZigDefaultFlags = true;
```
