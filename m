From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: 2.28.0 -> 4.x
Date: Sun, 25 Jan 2026 00:45:55 +0000
Message-ID: <480216.rc2724741021@nixpkgs.nixlore.dev>
In-Reply-To: <480216.patch.615afc70d670@nixpkgs.nixlore.dev>
References: <480216@nixpkgs.nixlore.dev> <480216.patch.615afc70d670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480216#discussion_r2724741021
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/local-ai/package.nix b/pkgs/by-name/lo/local-ai/package.nix
> @@ -108,21 +110,36 @@ let
> [...]
> +          cp ../tools/server/server-*.cpp grpc-server/
> +          cp ../tools/server/server-*.h grpc-server/
> +          cp ../vendor/nlohmann/json.hpp grpc-server/json.hpp
> +          cp ../vendor/cpp-httplib/httplib.h grpc-server/httplib.h
>            cp ${src}/backend/backend.proto grpc-server
> +          substituteInPlace grpc-server/grpc-server.cpp \
> +            --replace-warn "params.fit_params_target = 1024 * 1024 * 1024;" \
> +              "params.fit_params_target.assign(params.fit_params_target.size(), 1024ull * 1024 * 1024);"

Another `ull`

Maybe there is a real meaning, maybe it's a bad copy / paste
