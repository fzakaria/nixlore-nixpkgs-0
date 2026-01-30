From: "AucaCoyan" <AucaCoyan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beekeeper-studio: 5.5.3 -> 5.5.5
Date: Fri, 30 Jan 2026 15:02:38 +0000
Message-ID: <485015.rc2746704179@nixpkgs.nixlore.dev>
In-Reply-To: <485015.rc2746437026@nixpkgs.nixlore.dev>
References: <485015@nixpkgs.nixlore.dev> <485015.rc2746437026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485015#discussion_r2746704179
X-GitHub-Login: AucaCoyan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beekeeper-studio/package.nix b/pkgs/by-name/be/beekeeper-studio/package.nix
> @@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
>      fetchurl {
>        url = "https://github.com/beekeeper-studio/beekeeper-studio/releases/download/v${finalAttrs.version}/${asset}";
>        hash = selectSystem {

I tried to run that and it resulted:

```
error: flake 'flake:nixpkgs' does not provide attribute 'apps.x86_64-linux.nixpkgs-update', 'packages.x86_64-linux.nixpkgs-update', 'legacyPackages.x86_64-linux.nixpkgs-update' or 'nixpkgs-update'
```
Am I missing something in my configuration? I'm using nixos on unstable, with flakes enabled.

Tried also: 
```
nix-shell -p nixpkgs-update --run "nixpkgs-update -u beekeeper-studio"
```

and

```
nixpkgs-update -u beekeeper-studio
```

also unsuccessfully
