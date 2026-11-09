From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainerr: init at 3.31.0
Date: Mon, 09 Nov 2026 19:57:16 +0000
Message-ID: <577983.rc4517304769@nixpkgs.nixlore.dev>
In-Reply-To: <577983.patch.7bee82553d44@nixpkgs.nixlore.dev>
References: <577983@nixpkgs.nixlore.dev> <577983.patch.7bee82553d44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577983#discussion_r4517304769
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maintainerr/package.nix b/pkgs/by-name/ma/maintainerr/package.nix
> @@ -0,0 +1,221 @@
> [...]
> +    fi
> +    cp -r apps/ui/dist $out/lib/maintainerr/apps/server/dist/ui
> +    cp -r apps/server/assets $out/lib/maintainerr/apps/server/dist/assets
> +
> +    cp -r packages/contracts/dist packages/contracts/package.json $out/lib/maintainerr/packages/contracts/
> +    if [ -d packages/contracts/node_modules ]; then
> +      cp -r packages/contracts/node_modules $out/lib/maintainerr/packages/contracts/
> +    fi

Please use native nix conditions, so that we notice when the package changes
