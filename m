From: "sachin-sankar" <sachin-sankar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] usdb-syncer: init at 0.26.0
Date: Sat, 21 Nov 2026 17:50:03 +0000
Message-ID: <591384.rc4654135156@nixpkgs.nixlore.dev>
In-Reply-To: <591384.patch.f0a5c5e3f58a@nixpkgs.nixlore.dev>
References: <591384@nixpkgs.nixlore.dev> <591384.patch.f0a5c5e3f58a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591384#discussion_r4654135156
X-GitHub-Login: sachin-sankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usdb-syncer/package.nix b/pkgs/by-name/us/usdb-syncer/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +    sounddevice
> +    soundfile
> +    unidecode
> +    yt-dlp
> +  ];
> +
> +  nativeBuildInputs = [
> +    deno

It's already provided at runtime via makeWrapperArgs, so remove it from nativeBuildInputs.

```sh
❯ nix-store -qR $(nix-build -A usdb-syncer) | grep -E 'deno|ffmpeg'
/nix/store/5cpr1dhjyh1y4r9m37cdjzll9j82s6r7-ffmpeg-9.0.2-data
/nix/store/kx01y8p8mk38z9i66hf4kxb7l5wl45dv-ffmpeg-9.0.2-lib
/nix/store/inn87nb3kryc4kvdzva0975h6fv7l1fq-ffmpeg-headless-9.0.2-data
/nix/store/ljgm77kn0w7p2zlclsda9k3l6xmrx1r9-ffmpeg-headless-9.0.2-lib
/nix/store/2rsslckv6mkvvc9r6ikx2s426wimgva7-python3.14-ffmpeg-progress-yield-1.1.4
/nix/store/bv3zcd3zj114anda3v9jb2rx12ggwbni-deno-2.9.8
/nix/store/c26pwalf2lm16gi6qd39hlh373a7ns98-python3.14-ffmpeg-normalize-1.37.3
/nix/store/g02x8w554zwgflvm6fdnafqzzkrhh3rp-ffmpeg-9.0.2-bin
/nix/store/vjxi9938pbj85yzlq71hhas4wyvglp6d-ffmpeg-headless-9.0.2-bin
```
