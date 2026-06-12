From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] run0-sudo-shim: init at 1.3.1
Date: Fri, 12 Jun 2026 14:01:02 +0000
Message-ID: <531037.rc3403893424@nixpkgs.nixlore.dev>
In-Reply-To: <531037.patch.0f33c86ea293@nixpkgs.nixlore.dev>
References: <531037@nixpkgs.nixlore.dev> <531037.patch.0f33c86ea293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531037#discussion_r3403893424
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/run0-sudo-shim/package.nix b/pkgs/by-name/ru/run0-sudo-shim/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  env = {
> +    POLKIT_STDIN_AGENT = lib.getExe polkit-stdin-agent;
> +    RUN0 = lib.getExe' systemd "run0";
> +    TRUE = lib.getExe' coreutils "true";
> +  };
> +
> +  postInstall = ''
> +    ln -s $out/bin/${finalAttrs.pname} $out/bin/sudo

```suggestion
    ln -s $out/bin/run0-sudo-shim $out/bin/sudo
```
falls into the same bucket, see #277994 for some reasons why using pname like this is discouraged
