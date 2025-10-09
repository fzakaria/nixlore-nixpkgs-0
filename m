From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xss-lock: fix build with cmake 4
Date: Thu, 09 Oct 2025 21:54:58 +0000
Message-ID: <450286.rc2418039374@nixpkgs.nixlore.dev>
In-Reply-To: <450286.rc2417711497@nixpkgs.nixlore.dev>
References: <450286@nixpkgs.nixlore.dev> <450286.rc2417711497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450286#discussion_r2418039374
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xs/xss-lock/package.nix b/pkgs/by-name/xs/xss-lock/package.nix
> @@ -24,6 +24,12 @@ stdenv.mkDerivation {
>      sha256 = "040nqgfh564frvqkrkmak3x3h0yadz6kzk81jkfvd9vd20a9drh7";
>    };
>  
> +  patches = [
> +    # Update CMake minimum required version for CMake 4 compatibility
> +    # https://github.com/xdbob/xss-lock/pull/3

This is actually not the correct guidance

> When adding patches in this manner you should be reasonably sure that the used URL is stable. Patches referencing open pull requests will change when the PR is updated and code forges (such as GitHub) usually garbage collect commits that are no longer reachable due to rebases/amends.
> \- https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches
