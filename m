From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] styluslabs-write{,-bin}: update, add update script, and refactor
Date: Thu, 09 Oct 2025 14:55:19 +0000
Message-ID: <437318.rc2417070186@nixpkgs.nixlore.dev>
In-Reply-To: <437318.rc2416479137@nixpkgs.nixlore.dev>
References: <437318@nixpkgs.nixlore.dev> <437318.rc2416479137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437318#discussion_r2417070186
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/styluslabs-write/package.nix b/pkgs/by-name/st/styluslabs-write/package.nix
> @@ -7,53 +7,38 @@
> [...]
>  
>    hardeningDisable = [ "format" ];
>    makeFlags = [
>      "DEBUG=0"
>      "USE_SYSTEM_SDL=1"
> +    "GITREV=${lib.substring 0 7 finalAttrs.src.rev}"
> +    # The following line is matched with regex in update.rb.
> +    "GITCOUNT=14"

I think the short rev is only used for displaying in the UI. I made this change mainly to fix `GITCOUNT`.
