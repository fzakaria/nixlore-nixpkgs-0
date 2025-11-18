From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptomator-cli: init at 0.6.2
Date: Tue, 18 Nov 2025 23:24:17 +0000
Message-ID: <462118.rc2539934096@nixpkgs.nixlore.dev>
In-Reply-To: <462118.patch.46fb0c6a4b06@nixpkgs.nixlore.dev>
References: <462118@nixpkgs.nixlore.dev> <462118.patch.46fb0c6a4b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462118#discussion_r2539934096
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptomator-cli/package.nix b/pkgs/by-name/cr/cryptomator-cli/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +    # Determine native access package based on architecture
> +    NATIVE_ACCESS_PACKAGE="no.native.access.available"
> +    if [ "$(uname -m)" = "x86_64" ]; then
> +      NATIVE_ACCESS_PACKAGE="org.cryptomator.jfuse.linux.amd64"
> +    elif [ "$(uname -m)" = "aarch64" ]; then
> +      NATIVE_ACCESS_PACKAGE="org.cryptomator.jfuse.linux.aarch64"
> +    fi

This is an interesting solution, most of the time architecture checks are done inside Nix rather than shell commands.
What about this?

```suggestion
    NATIVE_ACCESS_PACKAGE=${
      if stdenv.hostPlatform.isx86_64 then
        "org.cryptomator.jfuse.linux.amd64"
      else if stdenv.hostPlatform.isAarch64 then
        "org.cryptomator.jfuse.linux.aarch64"
      else
        "no.native.access.available"
    }
```
