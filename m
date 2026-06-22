From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mirth: init at 0-unstable-2026-05-28
Date: Mon, 22 Jun 2026 13:30:23 +0000
Message-ID: <531744.rc3452577498@nixpkgs.nixlore.dev>
In-Reply-To: <531744.rc3450256570@nixpkgs.nixlore.dev>
References: <531744@nixpkgs.nixlore.dev> <531744.rc3450256570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531744#discussion_r3452577498
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mirth/package.nix b/pkgs/by-name/mi/mirth/package.nix
> @@ -34,6 +34,19 @@ stdenv.mkDerivation {
>    nativeBuildInputs = [ makeBinaryWrapper ];
>  
>    postPatch = ''
> +    ${lib.optionalString (with stdenv.buildPlatform; isAarch64 && isLinux) /* sh */ ''
> +      # st_mode offset in struct stat differs by architecture on Linux glibc:

@mrcjkb I left a link to the bug report… I’m still unsure if they accept patches as there is no mailing list mentioned, personal email, or even a `{HACKING,CONTRIBUTING}.txt` file. I used detective work (`git log`) to find an email but I haven’t gotten a response back from the maker after a week on whether or not patches are welcome.
