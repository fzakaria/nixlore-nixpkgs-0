From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber-lsp: init at 0.3.0
Date: Sat, 15 Aug 2026 18:41:47 +0000
Message-ID: <541013.rc3790003997@nixpkgs.nixlore.dev>
In-Reply-To: <541013.patch.f8cf3ec64d03@nixpkgs.nixlore.dev>
References: <541013@nixpkgs.nixlore.dev> <541013.patch.f8cf3ec64d03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541013#discussion_r3790003997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amber-lsp/package.nix b/pkgs/by-name/am/amber-lsp/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  strictDeps = true;
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  cargoHash = "sha256-YSoNYjru/CWEYNqSkjCKFDps3XmmCRo4VaZ6n/7pI5A=";
> +
> +  # Each of the 380+ async tests spins up a tokio runtime which can exhaust
> +  # memory if run in parallel on many cores.
> +  checkFlags = [ "--test-threads=4" ];

Can we use NIX_BUILD_CORES here?
