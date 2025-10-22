From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julec.hook: init
Date: Wed, 22 Oct 2025 14:04:39 +0000
Message-ID: <452762.rc2452223756@nixpkgs.nixlore.dev>
In-Reply-To: <452762.patch.155bcc68661d@nixpkgs.nixlore.dev>
References: <452762@nixpkgs.nixlore.dev> <452762.patch.155bcc68661d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452762#discussion_r2452223756
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/julec/hook.sh b/pkgs/by-name/ju/julec/hook.sh
> @@ -0,0 +1,74 @@
> [...]
> +  runHook postInstall
> +
> +  echo "Finished julecInstallHook"
> +}
> +
> +buildPhase=julecBuildHook
> +checkPhase=julecCheckHook
> +installPhase=julecInstallHook

Looking through the tree at the other build hooks, they gate these lines with something like this:

https://github.com/NixOS/nixpkgs/blob/d3eb3d6ce5955bd345a57830921818a68832f485/pkgs/by-name/wa/waf/setup-hook.sh#L67-L77

Let's do that.
