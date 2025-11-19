From: "aleclearmind" <aleclearmind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add ProjT Launcher
Date: Wed, 19 Nov 2025 17:42:00 +0000
Message-ID: <463237.rc2542992017@nixpkgs.nixlore.dev>
In-Reply-To: <463237@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237#discussion_r2542992017
X-GitHub-Login: aleclearmind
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

```suggestion
  projtlauncher = projtlauncher-unwrapped.override { inherit msaClientID gamemodeSupport; };
```
