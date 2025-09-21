From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/63] COSMIC Beta
Date: Sun, 21 Sep 2025 15:20:47 +0000
Message-ID: <440950.rc2366274428@nixpkgs.nixlore.dev>
In-Reply-To: <440950.rc2366207880@nixpkgs.nixlore.dev>
References: <440950@nixpkgs.nixlore.dev> <440950.rc2366207880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440950#discussion_r2366274428
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-initial-setup/package.nix b/pkgs/by-name/co/cosmic-initial-setup/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    hash = "sha256-o9/X9YwwcmkQ462/fUqOgb6OyQ5C23nyWuaKPFkz+QY=";
> +  };
> +
> +  cargoHash = "sha256-orwK9gcFXK4/+sfwRubcz0PP6YAFqsENRHnlSLttLxM=";
> +
> +  # cargo-auditable fails during the build when compiling the `crabtime::function`
> +  # procedural macro. It panics because the `--out-dir` flag is not passed to
> +  # the rustc wrapper.

I haven't investigated this issue, but it happens in this function:

https://github.com/pop-os/cosmic-initial-setup/blob/7d5c21cf1bd725a4264f53c990e5cc1b9da20985/src/page/welcome.rs#L11
