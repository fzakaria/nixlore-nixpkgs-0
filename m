From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: fix deprecated `lgpl2` license
Date: Sun, 06 Sep 2026 14:08:50 +0000
Message-ID: <560078.rc3944185016@nixpkgs.nixlore.dev>
In-Reply-To: <560078@nixpkgs.nixlore.dev>
References: <560078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560078#discussion_r3944185016
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calf/package.nix b/pkgs/by-name/ca/calf/package.nix
> @@ -48,7 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = {
>      homepage = "https://calf-studio-gear.org";
>      description = "Set of high quality open source audio plugins for musicians";
> -    license = lib.licenses.lgpl2;
> +    # Upstream's license statement is confusing but this is the text of the license
> +    license = lib.licenses.lgpl21Only;

https://github.com/calf-studio-gear/calf/blob/ccca87871be632dff890ddaff91b315a500c2439/src/jackhost.cpp#L7 — overall license is definitely non-lesser GPL2. Funny enough, most source files are marked «or later», but I guess the README is enough to make the project as a whole «only».
