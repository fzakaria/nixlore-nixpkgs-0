From: "Myzel394" <Myzel394@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] navidrome: Use tinygo + wasm & zip shrinking to reduce output size
Date: Tue, 09 Jun 2026 08:55:41 +0000
Message-ID: <529095.c4658103117@nixpkgs.nixlore.dev>
In-Reply-To: <529095@nixpkgs.nixlore.dev>
References: <529095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529095#issuecomment-4658103117
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After talking with the navidrome maintainers in their discord

Awesome, thanks for checking that out! I can see your concern with introducing tinygo "unnecessarily" even though standard Go compiles as well. I briefly checked what optimizations are available for standard Go, but I was only able to shave off ~200 KiB, so in total ~900 KiB total size. `tinygo` is still the winner.
 I think the other optimizations are also worth it (especially json & zip minification, since they're basically free).

> Could you link that package?

https://github.com/NixOS/nixpkgs/blob/4911739d603f282332f10383f19decdb29b8d08e/pkgs/by-name/go/go-away/package.nix that's also where I got the `export HOME=$(mktemp -d)` from

---

I think we just have different views here. My goal is to provide an optimized plugin, with the smallest file size possible; tinygo is already being used by the majority of Go based Navidrome plugins:
* https://github.com/NeptuneHub/AudioMuse-AI-NV-plugin/blob/66154bbdd76dd2159b70ec2ac5bc09cc57e20baf/Makefile#L7
* https://github.com/kgarner7/navidrome-listenbrainz-daily-playlist/blob/578028580b3ae8255f998d893d761163bcd25f0a/Makefile#L4
* even by the official maintainer: https://github.com/navidrome/apple-music-plugin/blob/063964becc6981f1ad28ff4649fdf8f9f30a523a/Makefile#L14
* https://github.com/sky8282/Netease-navidrome-plugin#%EF%B8%8F-%E6%88%96%E8%80%85%E8%87%AA%E8%A1%8C%E7%BC%96%E8%AF%91
* https://github.com/ikelvingo/navidrome-netease-metadata-plugin#%E7%BC%96%E8%AF%91
* https://github.com/andykelk/navidrome-ntfy-plugin/blob/3be711cd263fccb43db054c8f4feb1e14a3fb1a5/Makefile#L12
* https://github.com/e1025735/nd-rating-sync/blob/2984d6c303b5d16e386976cda33b92a88b45ad33/Makefile#L17

and all those plugins seem to be working fine without any issues. So people are using `tinygo` to build for prod and also expect their plugins to be compiled using `tinygo`.
Therefore it only makes sense to use that tool as well and adapt to it, not to adapt everthing to your tools.
