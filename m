From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapv: 0.2.1.2 -> 0.2.1.3
Date: Fri, 08 May 2026 19:07:54 +0000
Message-ID: <514552.rc3210781369@nixpkgs.nixlore.dev>
In-Reply-To: <514552.patch.02d2fdd68611@nixpkgs.nixlore.dev>
References: <514552@nixpkgs.nixlore.dev> <514552.patch.02d2fdd68611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514552#discussion_r3210781369
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openapv/package.nix b/pkgs/by-name/op/openapv/package.nix
> @@ -12,13 +12,13 @@ let
> [...]
>    pname = "openapv";
> -  version = "0.2.1.2";
> +  version = "0.2.1.3-fix";
>  
>    src = fetchFromGitHub {
>      owner = "AcademySoftwareFoundation";
>      repo = "openapv";
>      tag = "v${finalAttrs.version}";

Given that this is the only tag in the OpenAPV repo that uses this "-fix" suffix, and given that [the GitHub release](https://github.com/AcademySoftwareFoundation/openapv/releases/tag/v0.2.1.3-fix) is just titled "v0.2.1.3" without the "-fix" suffix, it seems like probably we shouldn't include it in the Nixpkgs version either:

```suggestion
  version = "0.2.1.3";

  src = fetchFromGitHub {
    owner = "AcademySoftwareFoundation";
    repo = "openapv";
    tag = "v${finalAttrs.version}-fix"; # Remove "-fix" for the next version.
```
