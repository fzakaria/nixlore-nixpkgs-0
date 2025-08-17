From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/minfeatures: init from minver.nix
Date: Sun, 17 Aug 2025 23:36:15 +0000
Message-ID: <433057.rc2281063181@nixpkgs.nixlore.dev>
In-Reply-To: <433057.patch.ab4281e9679a@nixpkgs.nixlore.dev>
References: <433057@nixpkgs.nixlore.dev> <433057.patch.ab4281e9679a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433057#discussion_r2281063181
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/default.nix b/default.nix
> @@ -1,12 +1,15 @@
>  let
> -  requiredVersion = import ./lib/minver.nix;
> +  missingFeatures = import ./lib/minfeatures.nix;
>  in
>  
> -if !builtins ? nixVersion || builtins.compareVersions requiredVersion builtins.nixVersion == 1 then
> +if builtins.length missingFeatures > 0 then

IIUC, `missingFeatures != []` is slightly more efficient since it won't count the list's length.

Not important here where the list is always small, but it's a good habit to get into for other scenarios.
