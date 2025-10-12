From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-oneapi.{base,hpc}: init at 2025.2.1.44
Date: Sun, 12 Oct 2025 02:55:31 +0000
Message-ID: <448561.rc2423302120@nixpkgs.nixlore.dev>
In-Reply-To: <448561.patch.6f80e9070507@nixpkgs.nixlore.dev>
References: <448561@nixpkgs.nixlore.dev> <448561.patch.6f80e9070507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448561#discussion_r2423302120
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-oneapi/package.nix b/pkgs/by-name/in/intel-oneapi/package.nix
> @@ -0,0 +1,179 @@
> [...]
> +          "fixupPhase"
> +        ];
> +
> +        # See https://software.intel.com/content/www/us/en/develop/documentation/installation-guide-for-intel-oneapi-toolkits-linux/top/installation/install-with-command-line.html
> +        installPhase = ''
> +          runHook preInstall
> +          # The installer expects a writeable home directory, even if installing elsewhere
> +          export HOME="$(mktemp -d)"

> [!NOTE]
> This is a non-blocking review comment.

Use `writableTmpDirAsHomeHook` instead
