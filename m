From: "CameronCandau" <CameronCandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.8.0
Date: Wed, 24 Jun 2026 15:33:43 +0000
Message-ID: <530138.rc3468322836@nixpkgs.nixlore.dev>
In-Reply-To: <530138.rc3456541148@nixpkgs.nixlore.dev>
References: <530138@nixpkgs.nixlore.dev> <530138.rc3456541148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530138#discussion_r3468322836
X-GitHub-Login: CameronCandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix
> @@ -0,0 +1,159 @@
> [...]
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ProtonDriveApps";
> +    repo = "sdk";
> +    tag = "cli/v${finalAttrs.version}";

Thanks for pointing this out and opening that issue upstream!

Especially after Proton's response, I think it makes more sense to pin the source by rev, at least for now, to avoid further confusion if tags are mutated again. I just updated the source pin to the [current commit for cli/v0.4.6](https://github.com/ProtonDriveApps/sdk/commit/e3d666b3395aa140b7629d8fdc46a8990c044c45) and refreshed the hash.

With that change, I'm hitting new build issues. I spent some time trying to patch further and got past a few failures, but just introduced/reached other errors and felt I was doing too much. Since some instability is expected upstream with the layout and packaging, I'm not sure this is the right path to go down. Here's the branch I was experimenting on in case it's helpful later: https://github.com/CameronCandau/nixpkgs/tree/proton-drive-cli-wip

I'm leaning toward waiting for upstream structure to settle a bit more, unless someone sees a cleaner approach on the Nix side.
