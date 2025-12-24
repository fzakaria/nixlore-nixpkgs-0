From: "water-sucks" <water-sucks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pangolin-cli: init at 0.2.0
Date: Wed, 24 Dec 2025 11:11:06 +0000
Message-ID: <473806.rc2645456738@nixpkgs.nixlore.dev>
In-Reply-To: <473806.rc2645403660@nixpkgs.nixlore.dev>
References: <473806@nixpkgs.nixlore.dev> <473806.rc2645403660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473806#discussion_r2645456738
X-GitHub-Login: water-sucks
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

It's set by default to `/homeless-shelter`, verified it by echoing it in `preVersionCheck`.

 `versionCheckHook` is hermetic and removes env vars unless they are specified in the keep list.
