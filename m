From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sieve-editor-gui: Pin nodejs to nodejs22
Date: Sun, 11 Jan 2026 00:01:22 +0000
Message-ID: <477694.rc2679101835@nixpkgs.nixlore.dev>
In-Reply-To: <477694.rc2677628980@nixpkgs.nixlore.dev>
References: <477694@nixpkgs.nixlore.dev> <477694.rc2677628980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477694#discussion_r2679101835
X-GitHub-Login: khaneliman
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

> In the diff for the review you basically undid the change that this PR is making while not supplying the alternative.
Which kinda makes it look as if ye were calling the PR pointless.
So with teh information provided there was no misunderstanding from my point of view.

"Doesn't need to be an override, just provide it as normal."


>Regardless of that I am not too keen of nodejs = nodejs_22; in this case, its too neat/tidy.
.override { nodejs = nodejs_22; } is uglier and far more likely to get me to come back and ensure the root cause gets fixed properly.
Thats personal preference though, in reality either work to get the package being built again.

Scroll through the list of https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+pin+nodejs+is%3Aclosed and try to follow the community standard. Not sure why PR feedback is being argued here for a single 1 line change suggestion from someone.
