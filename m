From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] nixos/lomiri: Exclude Morph Browser by default
Date: Tue, 02 Sep 2025 08:27:38 +0000
Message-ID: <439340.rc2315324341@nixpkgs.nixlore.dev>
In-Reply-To: <439340.patch.18ed3bc96740@nixpkgs.nixlore.dev>
References: <439340@nixpkgs.nixlore.dev> <439340.patch.18ed3bc96740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439340#discussion_r2315324341
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/lomiri.nix b/nixos/tests/lomiri.nix
> @@ -649,14 +650,14 @@ in
> [...]
> -              wait_for_text("Morph") # or Gallery, but Morph is already packaged
> +              wait_for_text("Gallery")
>                machine.screenshot("settings_lomiri-content-hub_peers")
>  
> -              # Select Morph as content source
> -              mouse_click(370, 100)
> +              # Select Gallery as content source
> +              mouse_click(460, 80)

Test is likely failing because this click is missing its target. Please figure out a working coordinate to put here, by launching the test interactively.

The coordinates need to be different here than on master because the version of Lomiri on the stable branch is lacking a commit that changes how the mouse tracks its position on the screen.
