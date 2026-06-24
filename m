From: "CameronCandau" <CameronCandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.8.0
Date: Wed, 24 Jun 2026 21:53:05 +0000
Message-ID: <530138.rc3470539749@nixpkgs.nixlore.dev>
In-Reply-To: <530138.rc3456541148@nixpkgs.nixlore.dev>
References: <530138@nixpkgs.nixlore.dev> <530138.rc3456541148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530138#discussion_r3470539749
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

> Have you by any chance looked at packaging the current main branch?

I hadn't yet, but I updated the package for the new layout and am now getting successful builds locally (nix build --impure and nixpkgs-review) against the current main rev here: https://github.com/ProtonDriveApps/sdk/commit/de46bb2059671b539e48b355cf8e85aac8b927ce. 

> So pointing to a rev might still cause issues later on if the repo keeps being this unstable...

That is a good point, I agree. Would it be acceptable to keep using rev for now and revisit later if tags become stable?
