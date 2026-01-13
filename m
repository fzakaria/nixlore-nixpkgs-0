From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libui-ng: fix tests with cmocka 2
Date: Tue, 13 Jan 2026 16:44:12 +0000
Message-ID: <478521.rc2687225634@nixpkgs.nixlore.dev>
In-Reply-To: <478521.rc2683550942@nixpkgs.nixlore.dev>
References: <478521@nixpkgs.nixlore.dev> <478521.rc2683550942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478521#discussion_r2687225634
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libui-ng/package.nix b/pkgs/by-name/li/libui-ng/package.nix
> @@ -23,6 +23,9 @@ stdenv.mkDerivation {
>  
>    patches = [
>      ./darwin-no-universal.patch
> +
> +    # https://github.com/libui-ng/libui-ng/pull/348
> +    ./0001-Remove-cm_print_error-declaration.patch

Actually, the patch is supposed to be vendored in this case:

> When adding patches in this manner you should be reasonably sure that the used URL is stable. Patches referencing open pull requests will change when the PR is updated and code forges (such as GitHub) usually garbage collect commits that are no longer reachable due to rebases/amends.[^1]

[^1]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches
