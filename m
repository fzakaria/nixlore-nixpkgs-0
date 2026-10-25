From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fuse2: drop
Date: Sun, 25 Oct 2026 20:54:49 +0000
Message-ID: <578828.rc4372376986@nixpkgs.nixlore.dev>
In-Reply-To: <578828.patch.a32a822914a1@nixpkgs.nixlore.dev>
References: <578828@nixpkgs.nixlore.dev> <578828.patch.a32a822914a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578828#discussion_r4372376986
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nak/package.nix b/pkgs/by-name/na/nak/package.nix
> @@ -44,6 +44,7 @@ buildGoModule (finalAttrs: {
>    passthru.updateScript = nix-update-script { };
>  
>    meta = {
> +    broken = true; # stuck on fuse2 via github.com/winfsp/cgofuse/fuse

You sure? Supposedly fuse3 is supported: https://github.com/winfsp/cgofuse/commit/a40e268cc95c0e0efb74dec0a6db186f2286fdf5, setting a go tag.

Following diff at least succeeds to build:
```diff
diff --git a/pkgs/by-name/na/nak/package.nix b/pkgs/by-name/na/nak/package.nix
index e5799f85e868..38cb483777ca 100644
--- a/pkgs/by-name/na/nak/package.nix
+++ b/pkgs/by-name/na/nak/package.nix
@@ -35,6 +35,9 @@ buildGoModule (finalAttrs: {
     fuse
   ];
 
+  tags = [ "fuse3" ];
+  env.CGO_CFLAGS = "-I${lib.getDev fuse}/include/fuse3";
+
   # Integration tests fail (requires connection to relays)
   doCheck = false;
 
@@ -44,7 +47,6 @@ buildGoModule (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    broken = true; # stuck on fuse2 via github.com/winfsp/cgofuse/fuse
     description = "Command-line tool for Nostr things";
     homepage = "https://github.com/fiatjaf/nak";
     changelog = "https://github.com/fiatjaf/nak/releases/tag/${finalAttrs.src.tag}";

```
