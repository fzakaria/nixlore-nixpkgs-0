From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gershwin-system: init at 0-unstable-2026-08-19
Date: Mon, 24 Aug 2026 22:39:10 +0000
Message-ID: <556229.rc3848048024@nixpkgs.nixlore.dev>
In-Reply-To: <556229.patch.4ade5a1a289c@nixpkgs.nixlore.dev>
References: <556229@nixpkgs.nixlore.dev> <556229.patch.4ade5a1a289c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556229#discussion_r3848048024
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gershwin-system/package.nix b/pkgs/by-name/ge/gershwin-system/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    wrapGNUstepAppsHook
> +  ];
> +
> +  buildInputs = [
> +    gnustep-back
> +  ];

This does not seems to change anything in the derivation! As a matter of fact, i see that the build step is not running:
```
Running phase: buildPhase
Nothing to build for gershwin-system
Running phase: installPhase
```
(also same with the previous build phase!)

so we can do:

```suggestion
  dontBuild = true;
```
