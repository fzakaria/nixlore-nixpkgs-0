From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kate-discord-rpc: init at 0-unstable-2026-03-17
Date: Fri, 21 Aug 2026 15:33:18 +0000
Message-ID: <555102.rc3831540480@nixpkgs.nixlore.dev>
In-Reply-To: <555102.patch.b31c23ca52b7@nixpkgs.nixlore.dev>
References: <555102@nixpkgs.nixlore.dev> <555102.patch.b31c23ca52b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555102#discussion_r3831540480
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kate-discord-rpc/package.nix b/pkgs/by-name/ka/kate-discord-rpc/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    kdePackages.ktexteditor
> +    kdePackages.kcoreaddons
> +    kdePackages.kconfig
> +    kdePackages.ki18n
> +    kdePackages.qtbase
> +    rapidjson
> +  ];
> +

Consider enabling `strictDeps = true;` to prevent accidental implicit dependencies from leaking into the build (this is commonly set on new `pkgs/by-name` derivations; e.g. `pkgs/by-name/ka/kara/package.nix:37`).
