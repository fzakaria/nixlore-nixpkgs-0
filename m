From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyxxd: fix build on Darwin
Date: Sun, 01 Feb 2026 20:22:21 +0000
Message-ID: <485976.rc2751902254@nixpkgs.nixlore.dev>
In-Reply-To: <485976.patch.00ce30046531@nixpkgs.nixlore.dev>
References: <485976@nixpkgs.nixlore.dev> <485976.patch.00ce30046531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485976#discussion_r2751902254
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinyxxd/package.nix b/pkgs/by-name/ti/tinyxxd/package.nix
> @@ -17,6 +17,14 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-ePLqbcwlqBK/x645Yf5pgHSCtBSd3mqktAHhomxU3dM=";
>    };
>  
> +  patches = [
> +    # Darwin fails to build due to the warning from the unused `-fno-plt` being turned into an error.
> +    (fetchpatch2 {

need to inject this
