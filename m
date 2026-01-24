From: "Red-M" <Red-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monado: Allow multiarch builds to work
Date: Sat, 24 Jan 2026 02:21:11 +0000
Message-ID: <473267.rc2723439771@nixpkgs.nixlore.dev>
In-Reply-To: <473267.rc2712574123@nixpkgs.nixlore.dev>
References: <473267@nixpkgs.nixlore.dev> <473267.rc2712574123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473267#discussion_r2723439771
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

using `cp`:
```
$ ls -alh ./result/share/openxr/1/
total 12K
lrwxrwxrwx 3 root root 130 Jan  1  1970 openxr_monado.i686.json -> /nix/store/9hc4r7igm8p4kjlqdvy39accd3qa77mb-monado-50294461ed14a708927769190041f5b5096d1ff5/share/openxr/1/openxr_monado.i686.json
lrwxrwxrwx 2 root root 125 Jan  1  1970 openxr_monado.json -> /nix/store/23cajig65hmxh0jypdkvbh337id9d04l-monado-50294461ed14a708927769190041f5b5096d1ff5/share/openxr/1/openxr_monado.json
lrwxrwxrwx 2 root root 132 Jan  1  1970 openxr_monado.x86_64.json -> /nix/store/23cajig65hmxh0jypdkvbh337id9d04l-monado-50294461ed14a708927769190041f5b5096d1ff5/share/openxr/1/openxr_monado.x86_64.json
```

using `ln -s`:
```
$ la ./result/share/openxr/1/
total 4.0K
lrwxrwxrwx 9 root root  18 Jan  1  1970 openxr_monado.i686.json -> openxr_monado.json
lrwxrwxrwx 2 root root 125 Jan  1  1970 openxr_monado.json -> /nix/store/sp0s7ncbw75c9nidlkh9ha0p776bb0yy-monado-50294461ed14a708927769190041f5b5096d1ff5/share/openxr/1/openxr_monado.json
lrwxrwxrwx 9 root root  18 Jan  1  1970 openxr_monado.x86_64.json -> openxr_monado.json
```

so no, this isn't working.
