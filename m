From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbrr: init at 0.4.0
Date: Tue, 29 Sep 2026 23:13:51 +0000
Message-ID: <557438.rc4139268848@nixpkgs.nixlore.dev>
In-Reply-To: <557438.patch.ea9dc6dec0c4@nixpkgs.nixlore.dev>
References: <557438@nixpkgs.nixlore.dev> <557438.patch.ea9dc6dec0c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557438#discussion_r4139268848
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbrr/package.nix b/pkgs/by-name/up/upbrr/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +    wrapProgram $out/bin/upbrr \
> +      --prefix PATH : ${lib.makeBinPath [ ffmpeg-headless ]}
> +  '';
> +
> +  ldflags = [
> +    "-X main.version=${finalAttrs.version}"
> +    "-X main.buildIdentifier="
> +  ];

```suggestion
  env.CGO_ENABLED = 0;

  ldflags = [
    "-s"
    "-X main.version=${finalAttrs.src.tag}"
  ];
```
Upstream sets `CGO_ENABLED = 0`, the `buildIdentifier` line was dead code, `-s` should be used for a smaller prod binary, and upstream passes the tag instead of the raw version here.
