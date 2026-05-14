From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut: init at 3.68.0
Date: Thu, 14 May 2026 01:40:10 +0000
Message-ID: <519226.rc3238525642@nixpkgs.nixlore.dev>
In-Reply-To: <519226.rc3237216240@nixpkgs.nixlore.dev>
References: <519226@nixpkgs.nixlore.dev> <519226.rc3237216240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519226#discussion_r3238525642
X-GitHub-Login: shelvacu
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

This doesn't work by itself; it would need to include `logger.ts` as well, and then it would need to `--replace-quiet` instead of `--replace-fail`, or be split into two commands. I would generally prefer patches here, the only reason this isn't a patch is because it needs to refer to `$out`. I could certainly see an argument for adding a patch with `@out@` or `@resources@` placeholders
