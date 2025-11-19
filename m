From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add ProjT Launcher
Date: Wed, 19 Nov 2025 18:40:15 +0000
Message-ID: <463237.rc2543156315@nixpkgs.nixlore.dev>
In-Reply-To: <463237.rc2543154301@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev> <463237.rc2543154301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237#discussion_r2543156315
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
> +  projtlauncher = projtlauncher-unwrapped.override { inherit msaClientID gamemodeSupport; };

Making this `projtlauncher'`(prime) ensures for code readability purposes that this is noted as a changed version and not the original.
