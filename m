From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipeweaver: init at 0.1.6
Date: Thu, 25 Jun 2026 09:37:32 +0000
Message-ID: <481474.rc3473356878@nixpkgs.nixlore.dev>
In-Reply-To: <481474.patch.c707a8edaac9@nixpkgs.nixlore.dev>
References: <481474@nixpkgs.nixlore.dev> <481474.patch.c707a8edaac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481474#discussion_r3473356878
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pipeweaver/package.nix b/pkgs/by-name/pi/pipeweaver/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +      substituteInPlace daemon/Cargo.toml --replace-fail 'build = "build.rs"' ""
> +
> +      mkdir -p daemon/web-content
> +      cp -r ${web}/* daemon/web-content/
> +    '';
> +
> +    # Provide GIT_HASH that build.rs would have set
> +    env.GIT_HASH = "v${finalAttrs.version}";

```suggestion
    env.GIT_HASH = finalAttrs.src.tag;
```
