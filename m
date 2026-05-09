From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remarshal_0_17: fix repo, use finalAttrs, use __structuredAttrs
Date: Sat, 09 May 2026 00:29:25 +0000
Message-ID: <517812.rc3211995189@nixpkgs.nixlore.dev>
In-Reply-To: <517812.patch.eef66bb462ac@nixpkgs.nixlore.dev>
References: <517812@nixpkgs.nixlore.dev> <517812.patch.eef66bb462ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517812#discussion_r3211995189
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/remarshal_0_17/package.nix b/pkgs/by-name/re/remarshal_0_17/package.nix
> @@ -62,11 +64,11 @@ pythonPackages.buildPythonApplication rec {
>    # nixpkgs-update: no auto update
>  
>    meta = {
> -    changelog = "https://github.com/remarshal-project/remarshal/releases/tag/v${version}";
> +    changelog = "https://github.com/remarshal-project/remarshal/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/remarshal-project/remarshal/releases/tag/${finalAttrs.src.tag}";
```
