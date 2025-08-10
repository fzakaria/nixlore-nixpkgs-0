From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] spirv-llvm-translator: update all versions, support LLVM 20 and 21
Date: Sun, 10 Aug 2025 22:04:42 +0000
Message-ID: <432015.rc2265461889@nixpkgs.nixlore.dev>
In-Reply-To: <432015.rc2265452981@nixpkgs.nixlore.dev>
References: <432015@nixpkgs.nixlore.dev> <432015.rc2265452981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432015#discussion_r2265461889
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spirv-llvm-translator/package.nix b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
> @@ -60,9 +60,27 @@ let
> [...]
> +    else
> +      fetchFromGitHub {
> +        owner = "KhronosGroup";
> +        repo = "SPIRV-Headers";
> +        # Latest commit on main branch as of 2025-08-10
> +        rev = "a7361efd139bf65de0e86d43b01b01e0b34d387f";
> +        hash = "sha256-Z03gXioXxtUviAmOXmPLHB/QaW3DQUGyaSXiAQj5UE4=";
> +      };

I'm unsure if updating spirv-headers is the right move, unless we want to point it to a nightly/unstable version. The commits required are not part of any release as of yet.

I could try to pinpoint the commits required and apply them as patches. In that case - apply them to the global package, or just add them in here with `applyPatches`?
