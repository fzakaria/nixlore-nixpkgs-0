From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gromit-mpx: fix build on CMake 4.0
Date: Sat, 11 Oct 2025 20:35:42 +0000
Message-ID: <451113.rc2423123781@nixpkgs.nixlore.dev>
In-Reply-To: <451113.patch.b663e5c52f4a@nixpkgs.nixlore.dev>
References: <451113@nixpkgs.nixlore.dev> <451113.patch.b663e5c52f4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451113#discussion_r2423123781
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gromit-mpx/package.nix b/pkgs/by-name/gr/gromit-mpx/package.nix
> @@ -30,6 +31,14 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-jHw4V2ZvfpT3PUihe/O+9BPsv+udFg5seMbYmxOz8Yk=";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      # https://github.com/bk138/gromit-mpx/pull/242
> +      url = "https://github.com/bk138/gromit-mpx/pull/242/commits/793fa6e472c8472e064a75eb328947d68d4efe3e.patch?full_index=1";

Please vendor commits from unmerged PRs, as they might still change during review and then GitHub regularly garbage-collects them
