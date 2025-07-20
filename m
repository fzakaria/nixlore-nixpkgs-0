From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octoprint: modernize, update OctoPrint-FirmwareCheck version
Date: Sun, 20 Jul 2025 15:37:34 +0000
Message-ID: <426962.rc2217864837@nixpkgs.nixlore.dev>
In-Reply-To: <426962.patch.6a204cf0e717@nixpkgs.nixlore.dev>
References: <426962@nixpkgs.nixlore.dev> <426962.patch.6a204cf0e717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426962#discussion_r2217864837
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octoprint/package.nix b/pkgs/by-name/oc/octoprint/package.nix
> @@ -219,7 +209,7 @@ let
>              inherit (self) python;
>              updateScript = nix-update-script { };
>              tests = {
> -              plugins = (callPackage ./plugins.nix { }) super self;
> +              plugins = (callPackage ./plugins.nix { }) self super;

Seems like `super` and `self` were accidentally swapped before this PR.

Now we can actually use `self` everywhere in the plugins.
(You only need to use `super` if you want to override stuff, and not just add extensions)
