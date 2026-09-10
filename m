From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbrr: init at 0.4.0
Date: Thu, 10 Sep 2026 13:07:23 +0000
Message-ID: <557438.rc3979365594@nixpkgs.nixlore.dev>
In-Reply-To: <557438.patch.ea9dc6dec0c4@nixpkgs.nixlore.dev>
References: <557438@nixpkgs.nixlore.dev> <557438.patch.ea9dc6dec0c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557438#discussion_r3979365594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbrr/package.nix b/pkgs/by-name/up/upbrr/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +  preBuild = ''
> +    mkdir -p "internal/webserver/assets"
> +    cp -R ${finalAttrs.upbrr-webui}/. "internal/webserver/assets"
> +  '';
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/upbrr \
> +      --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}

```suggestion
      --prefix PATH : ${lib.makeBinPath [ ffmpeg-headless ]}
```
probably, did not test this
