From: "nettika-cat" <nettika-cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mindwtr: init at 1.1.0
Date: Sun, 26 Jul 2026 19:02:40 +0000
Message-ID: <545524.rc3653204492@nixpkgs.nixlore.dev>
In-Reply-To: <545524.patch.22b4b655a929@nixpkgs.nixlore.dev>
References: <545524@nixpkgs.nixlore.dev> <545524.patch.22b4b655a929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545524#discussion_r3653204492
X-GitHub-Login: nettika-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mindwtr/package.nix b/pkgs/by-name/mi/mindwtr/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +
> +    impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
> +      "GIT_PROXY_COMMAND"
> +      "SOCKS_SERVER"
> +    ];
> +
> +    buildPhase = ''
> +      export HOME=$TMPDIR

Instead of setting `HOME` directly, you should add `writableTmpDirAsHomeHook` to your `nativeBuildInputs`. See under Setup Hooks: https://nixos.org/manual/nixpkgs/stable/#writable-tmpdir-as-home.sh
