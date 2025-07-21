From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pike: init at v8.0.2020
Date: Mon, 21 Jul 2025 20:25:56 +0000
Message-ID: <427071.rc2220238504@nixpkgs.nixlore.dev>
In-Reply-To: <427071.patch.3321f37e3252@nixpkgs.nixlore.dev>
References: <427071@nixpkgs.nixlore.dev> <427071.patch.3321f37e3252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427071#discussion_r2220238504
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pike/package.nix b/pkgs/by-name/pi/pike/package.nix
> @@ -0,0 +1,196 @@
> [...]
> +    autoPatchelfIgnoreMissingDeps = [
> +      "libcrypt.so.1"
> +      "libnsl.so.2"
> +    ];
> +
> +    unpackPhase = ''
> +      dpkg-deb -x $src .
> +    '';

You shouldn't have to set this explictly since there is a setuphook
https://github.com/NixOS/nixpkgs/blob/ba9d059a2b06fd6ea9393bdf106a85cded11e0d5/pkgs/by-name/dp/dpkg/setup-hook.sh

And if for some reason you do
```suggestion
    unpackCmd = "dpkg -x $src .";
```
