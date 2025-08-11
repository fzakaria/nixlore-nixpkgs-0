From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] spirv-llvm-translator: update all versions, support LLVM 20 and 21
Date: Mon, 11 Aug 2025 18:06:49 +0000
Message-ID: <432015.rc2267597771@nixpkgs.nixlore.dev>
In-Reply-To: <432015.rc2265452981@nixpkgs.nixlore.dev>
References: <432015@nixpkgs.nixlore.dev> <432015.rc2265452981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432015#discussion_r2267597771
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

How about keeping the version for 21 but marking as broken if `lib.versionOlder spirv-headers.version ...`? That way we'd get it 'for free' once spirv-headers gets a new release

Then again, by then `spirv-llvm-translator` may also be due for an update.

> Depending if it is a general issue or not

I'm currently working on packaging Intels LLVM fork and they also rely on bleeding edge spirv headers (though I'm packaging their nightly because the CMake changed around a bit since the last release)
But beyond that I don't think any current releases depend on these newer commits as of yet
