From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cygwin: add a system builder with a working nix
Date: Mon, 05 Jan 2026 20:56:10 +0000
Message-ID: <447520.rc2662783473@nixpkgs.nixlore.dev>
In-Reply-To: <447520.patch.b50f76797091@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev> <447520.patch.b50f76797091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520#discussion_r2662783473
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cygwin/default.nix b/pkgs/stdenv/cygwin/default.nix
> @@ -0,0 +1,512 @@
> [...]
> +  crossOverlays ? [ ],
> +  bootstrapFiles ?
> +    let
> +      table = {
> +        x86_64-cygwin = {
> +          # import ./bootstrap-files/x86_64-pc-cygwin.nix;
> +          unpack = import <nix/fetchurl.nix> {
> +            url = "https://github.com/corngood/nixpkgs/releases/download/bootstrap%2Fv0.1/unpack.nar.xz";

This bootstrap archive was built and uploaded by this GHA job:

https://github.com/corngood/nixpkgs/actions/runs/20643787328
https://github.com/corngood/nixpkgs/actions/workflows/cygwin-bootstrap.yml

Once #475998 is done, we should be able to use hydra builds like the other platforms.

This isn't used to build the tarball/installer.  It's only used when building on cygwin.
