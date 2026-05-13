From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut: init at 3.68.0
Date: Wed, 13 May 2026 20:23:25 +0000
Message-ID: <519226.rc3237216240@nixpkgs.nixlore.dev>
In-Reply-To: <519226.patch.9812036e856e@nixpkgs.nixlore.dev>
References: <519226@nixpkgs.nixlore.dev> <519226.patch.9812036e856e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519226#discussion_r3237216240
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
> @@ -0,0 +1,176 @@
> [...]
> +    ./undev.patch
> +    ./yarn-4.14-support.patch
> +  ];
> +
> +  postPatch = ''
> +    for f in src/main/ffmpeg.ts src/main/i18nCommon.ts; do
> +      substituteInPlace "$f" \
> +        --subst-var-by losslesscut_resources_path $out/share/losslesscut

```suggestion
        --replace-fail "app.isPackaged" "true" \
        --replace-fail "process.resourcesPath" "'$out/share/losslesscut'"
```
