From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sieve-editor-gui: Pin nodejs to nodejs22
Date: Sat, 10 Jan 2026 23:51:34 +0000
Message-ID: <477694.rc2679082742@nixpkgs.nixlore.dev>
In-Reply-To: <477694.rc2677628980@nixpkgs.nixlore.dev>
References: <477694@nixpkgs.nixlore.dev> <477694.rc2677628980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477694#discussion_r2679082742
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sieve-editor-gui/package.nix b/pkgs/by-name/si/sieve-editor-gui/package.nix
> @@ -28,7 +29,7 @@ let
>        '';
>  in
>  
> -buildNpmPackage {
> +buildNpmPackage.override { nodejs = nodejs_22; } {

The link to the other PR changes things because it is explicit.  

In the diff for the review you basically undid the change that this PR is making while not supplying the alternative.  
Which kinda makes it look as if ye were calling the PR pointless.   
So with teh information provided there was no misunderstanding from my point of view.

Regardless of that I am not too keen of ``nodejs = nodejs_22;`` in this case, its too neat/tidy.  
``.override { nodejs = nodejs_22; }`` is uglier and far more likely to get me to come back and ensure the root cause gets fixed properly.   
Thats personal preference though, in reality either work to get the package being built again.
