From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monado: Allow multiarch builds to work
Date: Sat, 10 Oct 2026 12:02:08 +0000
Message-ID: <473267.rc4237543219@nixpkgs.nixlore.dev>
In-Reply-To: <473267.patch.dd173a4c8f3b@nixpkgs.nixlore.dev>
References: <473267@nixpkgs.nixlore.dev> <473267.patch.dd173a4c8f3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473267#discussion_r4237543219
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
> @@ -149,17 +153,40 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      export XDG_CONFIG_DIRS=@out@/etc/xdg''${XDG_CONFIG_DIRS:+:''${XDG_CONFIG_DIRS}}
>    '';
>  
> +  # While it seems like you could use stdenv.hostPlatform.parsed.cpu.arch for the next variable, you can't, as this always sets the correct host CPU, even if you're using i686 packages on x86_64
> +  # This may not be correct on every CPU architecture as per, https://registry.khronos.org/OpenXR/specs/1.1/loader.html#architecture-identifiers
> +  postInstall = ''
> +    cp "$out/share/openxr/1/openxr_monado.json" "$out/share/openxr/1/openxr_monado.${stdenv.hostPlatform.parsed.cpu.name}.json"
> +  ''; # Do not change this from using `cp` as this will break the multiarch build because it will be pointing to openxr_monado.json for both the 32 bit json and the 64 bit json.

I don't really understand the comment about `stdenv.hostPlatform.parsed.cpu.arch` so instead I replaced it with an explanation why `stdenv.hostPlatform.parsed.cpu.name` works here.

```suggestion
  # It happens to be that we can use stdenv.hostPlatform.parsed.cpu.name for the architectures supported by this package.
  # See https://registry.khronos.org/OpenXR/specs/1.1/loader.html#architecture-identifiers
  postInstall = ''
    cp "$out/share/openxr/1/openxr_monado.json" "$out/share/openxr/1/openxr_monado.${stdenv.hostPlatform.parsed.cpu.name}.json"
  '';
```
