From: "Red-M" <Red-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monado: Allow multiarch builds to work
Date: Sat, 24 Jan 2026 02:09:41 +0000
Message-ID: <473267.rc2723429626@nixpkgs.nixlore.dev>
In-Reply-To: <473267.rc2712574123@nixpkgs.nixlore.dev>
References: <473267@nixpkgs.nixlore.dev> <473267.rc2712574123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473267#discussion_r2723429626
X-GitHub-Login: Red-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
> @@ -139,17 +143,40 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    setupHook = writeText "setup-hook" ''
>      export XDG_CONFIG_DIRS=@out@/etc/xdg''${XDG_CONFIG_DIRS:+:''${XDG_CONFIG_DIRS}}
>    '';
>  
> +  # While it seems like you could use stdenv.hostPlatform.parsed.cpu.arch for the next variable, you can't, as this always sets the correct host CPU, even if you're using i686 packages on x86_64
> +  # This may not be correct on every CPU architecture as per, https://registry.khronos.org/OpenXR/specs/1.1/loader.html#architecture-identifiers
> +  postInstall = ''
> +    cp "$out/share/openxr/1/openxr_monado.json" "$out/share/openxr/1/openxr_monado.${stdenv.hostPlatform.parsed.cpu.name}.json"

This isn't about conflicts, this is about if the actual multiarch build will work, you're working on theory and I'm pretty sure someone else made the same suggestion and once I tested it, showed that it didn't work.

I need to retest it for confirmation.
