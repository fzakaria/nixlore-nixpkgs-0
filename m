From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Mon, 07 Sep 2026 03:30:13 +0000
Message-ID: <552984.rc3946337908@nixpkgs.nixlore.dev>
In-Reply-To: <552984.rc3938833570@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev> <552984.rc3938833570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#discussion_r3946337908
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +        sqlite
> +      ]
> +    }
> +    export PATH=${
> +      lib.makeBinPath [
> +        finalAttrs.nodejs
> +        ffmpeg
> +        yt-dlp

Thanks. No need to put `fontconfig` into PATH, it's not directly invoked by aurral.

---

Ideally, we would validate that artwork is actually generated with the right text. It should be technically doable in nixos test (onboard, trigger artwork generation, fetch it and OCR...), but I don't think it's worth putting it in scope here. An interested party can do it as a follow-up.
