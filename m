From: "FirelightFlagboy" <FirelightFlagboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codediff: init at 0.28.1
Date: Fri, 20 Nov 2026 10:24:50 +0000
Message-ID: <590580.rc4641290305@nixpkgs.nixlore.dev>
In-Reply-To: <590580.rc4641155753@nixpkgs.nixlore.dev>
References: <590580@nixpkgs.nixlore.dev> <590580.rc4641155753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590580#discussion_r4641290305
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codediff/package.nix b/pkgs/by-name/co/codediff/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  pkg-config,
> +  rustPlatform,
> +  useMoldLinker,
> +  withMold ? clangStdenv.hostPlatform.isLinux,
> +}:
> +
> +let
> +  stdenv = if withMold then useMoldLinker clangStdenv else clangStdenv;

What make you think that? 

When mold is enabled (`withMold = true`) it wrap `clangStdenv` with `useMoldLinker`
