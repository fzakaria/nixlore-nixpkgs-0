From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Sun, 04 Oct 2026 18:01:21 +0000
Message-ID: <491344.rc4178713672@nixpkgs.nixlore.dev>
In-Reply-To: <491344.rc2818186680@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.rc2818186680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r4178713672
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
> @@ -0,0 +1,284 @@
> [...]
> +    "*-darwin*"
> +    "*-ia32*"
> +    "fsevents"
> +  ];
> +
> +  stripFindArgs = lib.concatStringsSep " -o " (map (p: "-name '${p}'") stripPatterns);
> +in
> +  stdenv.mkDerivation (finalAttrs: {

The current build [rebuilds font-scanner with node-gyp](https://github.com/NixOS/nixpkgs/blob/4d03b97ebc62118f88d90c5f2442ea9d79a5eb94/pkgs/by-name/vo/vortex/package.nix#L249-L251), so it needs a compiler. The standard stdenv passes the hosted x86_64-linux build.

AI-assisted: OpenCode (Sol-6.1).
