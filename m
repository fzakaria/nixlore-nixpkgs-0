From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci/eval/compare/maintainers: first-class by-name support
Date: Fri, 17 Oct 2025 13:48:09 +0000
Message-ID: <452566.rc2440094007@nixpkgs.nixlore.dev>
In-Reply-To: <452566.patch.f33892fcc984@nixpkgs.nixlore.dev>
References: <452566@nixpkgs.nixlore.dev> <452566.patch.f33892fcc984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452566#discussion_r2440094007
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
> @@ -11,13 +11,23 @@ let
>  
>    changedpaths = lib.importJSON changedpathsjson;
>  
> +  # Extract attributes that changed from by-name paths.
> +  # This allows pinging reviewers for pure refactors.
> +  touchedattrs = lib.pipe changedpaths [
> +    (lib.filter (changed: lib.hasPrefix "pkgs/by-name/" changed))
> +    (map (path: lib.elemAt (lib.splitString "/" path) 3))

We could utilize the `pipe` a bit more:

```suggestion
    (map (lib.splitString "/"))
    (map (path: lib.elemAt path 3))
```
