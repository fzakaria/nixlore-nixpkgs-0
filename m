From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reflection: init at 0.4
Date: Tue, 18 Aug 2026 15:47:31 +0000
Message-ID: <553858.rc3805677610@nixpkgs.nixlore.dev>
In-Reply-To: <553858.patch.f0da025ffbd8@nixpkgs.nixlore.dev>
References: <553858@nixpkgs.nixlore.dev> <553858.patch.f0da025ffbd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553858#discussion_r3805677610
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reflection/package.nix b/pkgs/by-name/re/reflection/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit (finalAttrs) pname version src;
> +    hash = "sha256-3RR/YfJsq0eaRhaVVnocV5R1fbQ6YKsQ3QVZ1dc5HsI=";
> +  };
> +
> +  PKG_CONFIG_PATH = "${openssl.dev}/lib/pkgconfig";

No longer required by adding `openssl` to `buildInputs`. Also, `nix-init` suggested adding `LIBSQLITE3_SYS_USE_PKG_CONFIG` for `sqlite`.

```suggestion
  env = {
    LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
  };
```
