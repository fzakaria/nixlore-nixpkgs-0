From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxer-canary-bin: init at 2026.1113.44516
Date: Tue, 20 Oct 2026 13:36:34 +0000
Message-ID: <552820.rc4325584398@nixpkgs.nixlore.dev>
In-Reply-To: <552820.r5585554586@nixpkgs.nixlore.dev>
References: <552820@nixpkgs.nixlore.dev> <552820.r5585554586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552820#discussion_r4325584398
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluxer-canary/package.nix b/pkgs/by-name/fl/fluxer-canary/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    };
> +  };
> +
> +  source = sources.${stdenv.hostPlatform.system} or sources.x86_64-linux;
> +
> +  src = fetchurl {
> +    name = "${pname}-${version}.AppImage";
> +    url = "https://api.canary.fluxer.app/dl/desktop/canary/linux/${source.arch}/${version}/appimage";

This redirects to:

```suggestion
    url = "https://pkgs.fluxer.com/desktop/canary/linux/${source.arch}/${version}/appimage";
```
