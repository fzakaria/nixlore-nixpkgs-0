From: "euphemism" <euphemism@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nub: init at 0.2.3
Date: Fri, 26 Jun 2026 20:35:18 +0000
Message-ID: <535802.rc3483986465@nixpkgs.nixlore.dev>
In-Reply-To: <535802.patch.82076607835b@nixpkgs.nixlore.dev>
References: <535802@nixpkgs.nixlore.dev> <535802.patch.82076607835b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535802#discussion_r3483986465
X-GitHub-Login: euphemism
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nub/package.nix b/pkgs/by-name/nu/nub/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    installShellFiles
> +    makeWrapper
> +  ]
> +  ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [ autoPatchelfHook ];
> +
> +  # The prebuilt Linux binary and nub-native.node link glibc (libc, libm, libgcc_s)
> +  # and hard-code a /lib64 interpreter — autoPatchelfHook rewrites both for the Nix store.
> +  buildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [ stdenvNoCC.cc.cc.lib ];

I don't know if this is a true statement, or how to verify it. Came from the upstream flake.
