From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hp-unified-linux-driver: init at 1.00.39.12_00.15
Date: Thu, 18 Dec 2025 21:41:22 +0000
Message-ID: <468537.rc2632737044@nixpkgs.nixlore.dev>
In-Reply-To: <468537.patch.9ad97e2943f6@nixpkgs.nixlore.dev>
References: <468537@nixpkgs.nixlore.dev> <468537.patch.9ad97e2943f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468537#discussion_r2632737044
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hp-unified-linux-driver/package.nix b/pkgs/by-name/hp/hp-unified-linux-driver/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +    inherit version;
> +
> +    unpackPhase = ''
> +      cp ${patchedWrapper} libsane-smfp-wrapper.c
> +    '';
> +
> +    buildPhase = ''
> +      cc -fPIC -shared libsane-smfp-wrapper.c -o ${wrapperLibName}

```suggestion
      $CC -fPIC -shared libsane-smfp-wrapper.c -o ${wrapperLibName}
```
