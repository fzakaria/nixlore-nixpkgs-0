From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pangolin-cli: init at 0.2.0
Date: Wed, 24 Dec 2025 10:44:33 +0000
Message-ID: <473806.rc2645403660@nixpkgs.nixlore.dev>
In-Reply-To: <473806.patch.a772721da00b@nixpkgs.nixlore.dev>
References: <473806@nixpkgs.nixlore.dev> <473806.patch.a772721da00b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473806#discussion_r2645403660
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pangolin-cli/package.nix b/pkgs/by-name/pa/pangolin-cli/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +      --bash <($out/bin/pangolin completion bash) \
> +      --fish <($out/bin/pangolin completion fish) \
> +      --zsh <($out/bin/pangolin completion zsh)
> +  '';
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckKeepEnvironment = [ "HOME" ];

You haven't added `writableTmpDirAsHomeHook`, does this really do anything?
