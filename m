From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsshd: 0.1.9 -> 0.1.11
Date: Mon, 30 Nov 2026 21:25:19 +0000
Message-ID: <594923.rc4745718339@nixpkgs.nixlore.dev>
In-Reply-To: <594923.patch.0e031df9c6ff@nixpkgs.nixlore.dev>
References: <594923@nixpkgs.nixlore.dev> <594923.patch.0e031df9c6ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594923#discussion_r4745718339
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsshd/package.nix b/pkgs/by-name/ts/tsshd/package.nix
> @@ -2,56 +2,52 @@
> [...]
> +  vendorHash = "sha256-45UmfPskyoamoFV+gXnHvqakH0g3C5nRFS80HfXiR2Q=";
>  
>    ldflags = [
>      "-s"
>      "-w"
>    ];
>  
> +  patches = lib.optionals (finalAttrs.version == "0.1.11") [

No, make it unconditional, so we don't forget to remove it on the next release.
