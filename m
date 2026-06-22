From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-patina: init at 1.7.0
Date: Mon, 22 Jun 2026 07:17:46 +0000
Message-ID: <530825.rc3450407940@nixpkgs.nixlore.dev>
In-Reply-To: <530825.patch.df57414e817c@nixpkgs.nixlore.dev>
References: <530825@nixpkgs.nixlore.dev> <530825.patch.df57414e817c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530825#discussion_r3450407940
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-patina/package.nix b/pkgs/by-name/zs/zsh-patina/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +  postInstall = ''
> +    install -Dm644 LICENSE $out/share/licenses/zsh-patina/LICENSE
> +    installShellCompletion --cmd zsh-patina --zsh <($out/bin/zsh-patina completion)
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };

Put this line before meta but after everything else.
