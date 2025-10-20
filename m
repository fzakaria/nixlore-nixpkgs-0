From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrive: 2.5.6 -> 2.5.7
Date: Mon, 20 Oct 2025 15:13:09 +0000
Message-ID: <446779.rc2445316989@nixpkgs.nixlore.dev>
In-Reply-To: <446779.rc2443209411@nixpkgs.nixlore.dev>
References: <446779@nixpkgs.nixlore.dev> <446779.rc2443209411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446779#discussion_r2445316989
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedrive/package.nix b/pkgs/by-name/on/onedrive/package.nix
> @@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      for s in $out/lib/systemd/user/onedrive.service $out/lib/systemd/system/onedrive@.service; do
>        substituteInPlace $s \
> -        --replace-fail "/usr/bin/sleep" "${coreutils}/bin/sleep"
> +        --replace-fail "/bin/sh -c 'sleep 15'" "${lib.getExe' coreutils "sleep"} 15"

Yes, I agree. Then the replace is ok as it's making it point to coreutils. Looks good to me.
