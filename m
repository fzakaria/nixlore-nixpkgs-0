From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-cli: build from source and 0.14.2 -> 0.14.3
Date: Sun, 03 May 2026 17:41:51 +0000
Message-ID: <515962.rc3178510185@nixpkgs.nixlore.dev>
In-Reply-To: <515962.patch.8b6f1f024b15@nixpkgs.nixlore.dev>
References: <515962@nixpkgs.nixlore.dev> <515962.patch.8b6f1f024b15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515962#discussion_r3178510185
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-cli/package.nix b/pkgs/by-name/si/signal-cli/package.nix
> @@ -1,66 +1,100 @@
> [...]
> +    mkdir -p $out/lib $out/bin
> +
> +    cp build/install/signal-cli/lib/* $out/lib/
> +    cp ${libsignal-jni}/lib/* $out/lib/
>    ''
>    + (
> -    if stdenvNoCC.hostPlatform.isLinux then
> +    if stdenv.hostPlatform.isLinux then

```suggestion
    lib.optionalString stdenv.hostPlatform.isLinux ''
```
