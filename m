From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] spirv-llvm-translator: update all versions, support LLVM 20 and 21
Date: Mon, 11 Aug 2025 16:54:50 +0000
Message-ID: <432015.rc2267433032@nixpkgs.nixlore.dev>
In-Reply-To: <432015.rc2265452981@nixpkgs.nixlore.dev>
References: <432015@nixpkgs.nixlore.dev> <432015.rc2265452981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432015#discussion_r2267433032
X-GitHub-Login: SuperSandro2000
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

> I'm unsure if updating spirv-headers is the right move, unless we want to point it to a nightly/unstable version. The commits required are not part of any release as of yet.

Yeah, you're right. We should probably not do this as the last release is not even 2 months old.

> I could try to pinpoint the commits required and apply them as patches. In that case - apply them to the global package, or just add them in here with `applyPatches`?

Depending if it is a general issue or not. If it is one, we could apply it globally but that probably would trigger lots of rebuilds. Right now we are not even at 100.

Or maybe we just split out the version for 21 for now and merge the rest and wait a little bit for 21?
