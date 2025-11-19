From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add ProjT Launcher
Date: Wed, 19 Nov 2025 22:06:12 +0000
Message-ID: <463237.rc2543714502@nixpkgs.nixlore.dev>
In-Reply-To: <463237.r3484916673@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev> <463237.r3484916673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237#discussion_r2543714502
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projtlauncher/package.nix b/pkgs/by-name/pr/projtlauncher/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +) "textToSpeechSupport only has an effect on Linux.";
> +
> +let
> +  projtlauncher' = projtlauncher-unwrapped.override { inherit msaClientID gamemodeSupport; };
> +in
> +
> +symlinkJoin {
> +  pname = "projtlauncher";

```suggestion
  pname = "projtlauncher-wrapped";
```

So it is clearer to people with nom or looking at the actual derivation that it is in fact a wrapper.
