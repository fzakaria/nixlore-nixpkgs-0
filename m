From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fetch distros at build time
Date: Fri, 10 Apr 2026 18:08:43 +0000
Message-ID: <507728.rc3065985376@nixpkgs.nixlore.dev>
In-Reply-To: <507728.patch.c153f6b738fe@nixpkgs.nixlore.dev>
References: <507728@nixpkgs.nixlore.dev> <507728.patch.c153f6b738fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507728#discussion_r3065985376
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
> @@ -184,9 +266,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +          $out/opt/${binaryName}/${binaryName}
> +    else
> +      chmod +x $out/opt/${binaryName}/updater_bootstrap
> +      patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
> +          $out/opt/${binaryName}/updater_bootstrap
> +      install -Dm755 ${bootstrapLauncher}/bin/${binaryName} \
> +          $out/opt/${binaryName}/${binaryName}
> +    fi

patchelf shouldn't be necessary here, as autoPatchelfHook is already doing this for us. Not sure why it was there before though :/
