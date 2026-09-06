From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: fix deprecated `lgpl2` license
Date: Sun, 06 Sep 2026 15:32:42 +0000
Message-ID: <560078.rc3944427552@nixpkgs.nixlore.dev>
In-Reply-To: <560078.rc3944185016@nixpkgs.nixlore.dev>
References: <560078@nixpkgs.nixlore.dev> <560078.rc3944185016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560078#discussion_r3944427552
X-GitHub-Login: GraysonTinker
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

True, but look at the text of the license that upstream calls GPLv2.1 (which doesn't exist): https://github.com/calf-studio-gear/calf/blob/master/licenses/GPL-2.1.txt

Maybe I'll just end up cutting that one package from this PR until I get a response from upstream.
