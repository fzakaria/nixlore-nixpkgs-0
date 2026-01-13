From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isabelle: 2025 -> 2025-1
Date: Tue, 13 Jan 2026 01:31:12 +0000
Message-ID: <474227.rc2684495785@nixpkgs.nixlore.dev>
In-Reply-To: <474227.rc2683322070@nixpkgs.nixlore.dev>
References: <474227@nixpkgs.nixlore.dev> <474227.rc2683322070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474227#discussion_r2684495785
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
> @@ -21,13 +22,39 @@
>  }:
>  
>  let
> -  vampire' = vampire.overrideAttrs (_: {
> +  java = openjdk21;
> +
> +  polyml' = polyml.overrideAttrs {

I'm not sure we should add it into nixpkgs, it's a single extra commit on top of 5.9.2 that isabelle needs because of left and right shifting not being implemented correctly, but it has been cherry picked from a commit that will be included in the next release. Again, we don't really want to use anything other than polyml 5.9.2 with the fix because we're already replacing the bundled binary with our own nix built one, so we want to be as close as possible to the same binary with the same features. But @jvanbruegge may know more
