From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.3.0 -> 1.3.2
Date: Wed, 25 Mar 2026 06:39:37 +0000
Message-ID: <503181.rc2986130969@nixpkgs.nixlore.dev>
In-Reply-To: <503181.patch.a4fe342e04c2@nixpkgs.nixlore.dev>
References: <503181@nixpkgs.nixlore.dev> <503181.patch.a4fe342e04c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503181#discussion_r2986130969
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -15,15 +15,23 @@
> [...]
>      owner = "anomalyco";
>      repo = "opencode";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-JQsccVflS/GAjzguvZTLn7UH7tsou8yCSlaA48DVY10=";
> +    hash = "sha256-04eOIBHX9e8Brwn+uL/7q8szvRUilr4G0B8eB76dhKU=";
>    };
>  
> +  nativeBuildInputs = [

`nativeBuildInputs` are processed very early—before any of the standard phases (including unpackPhase and patchPhase). 
It setup hooks from packages like nodejs run before postPatch executes.

`nativeBuildInputs` is confusing name.
