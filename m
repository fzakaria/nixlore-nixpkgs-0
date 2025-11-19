From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add ProjT Launcher
Date: Wed, 19 Nov 2025 18:42:42 +0000
Message-ID: <463237.rc2543162417@nixpkgs.nixlore.dev>
In-Reply-To: <463237.rc2542992017@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev> <463237.rc2542992017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237#discussion_r2543162417
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projtlauncher/package.nix b/pkgs/by-name/pr/projtlauncher/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +) "controllerSupport only has an effect on Linux.";
> +
> +assert lib.assertMsg (
> +  textToSpeechSupport -> stdenv.hostPlatform.isLinux
> +) "textToSpeechSupport only has an effect on Linux.";
> +
> +let
> +  projtlauncher' = projtlauncher-unwrapped.override { inherit msaClientID gamemodeSupport; };

Why remove the prime? This should be kept imo because it helps remind the reader of the code that this is an altered version.
