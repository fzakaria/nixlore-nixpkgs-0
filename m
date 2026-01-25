From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: 2.28.0 -> 4.x
Date: Sun, 25 Jan 2026 00:41:19 +0000
Message-ID: <480216.rc2724738723@nixpkgs.nixlore.dev>
In-Reply-To: <480216.patch.615afc70d670@nixpkgs.nixlore.dev>
References: <480216@nixpkgs.nixlore.dev> <480216.patch.615afc70d670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480216#discussion_r2724738723
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/local-ai/package.nix b/pkgs/by-name/lo/local-ai/package.nix
> @@ -371,8 +428,17 @@ let
> [...]
> +      if [ -f backend/go/image/stablediffusion-ggml/Makefile ]; then
> +        sed -i backend/go/image/stablediffusion-ggml/Makefile \
> +          -e '/^libsd/ s,$, $(COMBINED_LIB),'
> +      fi
> +
> +      substituteInPlace backend/cpp/llama-cpp/grpc-server.cpp \
> +        --replace-warn "params.fit_params_target = 1024 * 1024 * 1024;" \
> +          "params.fit_params_target.assign(params.fit_params_target.size(), 1024ull * 1024 * 1024);"

What is `ull` ?

```suggestion
          "params.fit_params_target.assign(params.fit_params_target.size(), 1024 * 1024 * 1024);"
```
