From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrocket: 23.09 -> 24.12
Date: Thu, 03 Sep 2026 12:17:43 +0000
Message-ID: <534150.rc3924416138@nixpkgs.nixlore.dev>
In-Reply-To: <534150.patch.6704a346c053@nixpkgs.nixlore.dev>
References: <534150@nixpkgs.nixlore.dev> <534150.patch.6704a346c053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534150#discussion_r3924416138
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrocket/package.nix b/pkgs/by-name/op/openrocket/package.nix
> @@ -2,58 +2,69 @@
> [...]
> +
> +    mkdir -p swing/build/libs
> +    jar cf swing/build/libs/swing-${finalAttrs.version}.jar -C dummy_dir .
> +
> +    # patch the jogamp repository to allow HTTP fallback redirects
> +    substituteInPlace build.gradle \
> +      --replace-fail 'url "https://jogamp.org/deployment/maven/"' \
> +      'url "https://www.jogamp.org/deployment/maven/"; allowInsecureProtocol = true'

This does not match the pinned source so `--replace-fail` aborts. We should also keep the host unchanged too, since `deps.json` is keyed by `jogamp.org`:

```suggestion
    substituteInPlace build.gradle \
      --replace-fail 'url = "https://jogamp.org/deployment/maven/"' \
      'url = "https://jogamp.org/deployment/maven/"; allowInsecureProtocol = true'
```
