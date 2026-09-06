From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dora-ssr: init at 1.9.2
Date: Sun, 06 Sep 2026 10:53:59 +0000
Message-ID: <559941.rc3943721982@nixpkgs.nixlore.dev>
In-Reply-To: <559941.patch.4c3f836e1cdd@nixpkgs.nixlore.dev>
References: <559941@nixpkgs.nixlore.dev> <559941.patch.4c3f836e1cdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559941#discussion_r3943721982
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dora-ssr/package.nix b/pkgs/by-name/do/dora-ssr/package.nix
> @@ -0,0 +1,219 @@
> [...]
> +    else
> +      throw "dora-ssr: unsupported host architecture";
> +
> +  bgfxArch = if stdenv.hostPlatform.isAarch64 then "arm64" else "x86_64";
> +  waGoArch = if stdenv.hostPlatform.isAarch64 then "arm64" else "amd64";
> +  waLibArch = if stdenv.hostPlatform.isAarch64 then "aarch64" else "amd64";
> +  rustTarget =
> +    if stdenv.hostPlatform.isAarch64 then "aarch64-unknown-linux-gnu" else "x86_64-unknown-linux-gnu";

```suggestion
    "${bgfxArch}-unknown-linux-gnu";
```
