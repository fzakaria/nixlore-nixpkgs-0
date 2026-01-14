From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprland: remove git from buildInputs
Date: Wed, 14 Jan 2026 20:20:52 +0000
Message-ID: <480056.rc2691913474@nixpkgs.nixlore.dev>
In-Reply-To: <480056.patch.f664ba1b3340@nixpkgs.nixlore.dev>
References: <480056@nixpkgs.nixlore.dev> <480056.patch.f664ba1b3340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480056#discussion_r2691913474
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
> @@ -104,17 +103,22 @@ customStdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    # variables used by CMake, and shown in `hyprctl version`
>    env = {
>      GIT_BRANCH = info.branch;
> -    GIT_COMMITS = info.commit_hash;
> +    # The amount of commits altogether. Not really worth getting that info from
> +    # GitHub's API, so we set a dummy value.
> +    GIT_COMMITS = "-1";

if we already have the information, why not use it? I believe this is used by the cli and just part of the update script to fetch. 

```bash
hyprland --version
Hyprland 0.53.1 built from branch v0.53.1-b at commit ab1d80f3d6aebd57a0971b53a1993b1c1dfe0b09 clean (version: bump to 0.53.1).
Date: 2026-01-02
Tag: v0.53.1, commits: ab1d80f3d6aebd57a0971b53a1993b1c1dfe0b09

Libraries:
Hyprgraphics: built against 0.5.0, system has unknown
Hyprutils: built against 0.11.0, system has unknown
Hyprcursor: built against 0.1.13, system has unknown
Hyprlang: built against 0.6.8, system has unknown
Aquamarine: built against 0.10.0, system has unknown

Version ABI string: ab1d80f3d6aebd57a0971b53a1993b1c1dfe0b09_aq_0.10_hu_0.11_hg_0.5_hc_0.1_hlg_0.6
flags set:
nix
```
