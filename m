From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uradvd: init at 0-unstable-2025-08-16
Date: Thu, 11 Sep 2025 12:45:22 +0000
Message-ID: <441481.rc2340676539@nixpkgs.nixlore.dev>
In-Reply-To: <441481.patch.0ebca7541f59@nixpkgs.nixlore.dev>
References: <441481@nixpkgs.nixlore.dev> <441481.patch.0ebca7541f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441481#discussion_r2340676539
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ur/uradvd/package.nix b/pkgs/by-name/ur/uradvd/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    hash = "sha256-PyOAt9dTFdHHF7OlHi9BBTjCN2Hmk8BsHkD2rV94ZDM=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    install -m755 uradvd "$out/bin"
> +    runHook postInstall

```suggestion
  installPhase = ''
    runHook preInstall

    install -D --mode=0755 uradvd --target-directory "$out/bin"

    runHook postInstall
```
