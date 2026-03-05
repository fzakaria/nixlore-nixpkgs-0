From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildstream/buildstream-plugins: ignore Git tags containing `dev` substring
Date: Thu, 05 Mar 2026 00:29:42 +0000
Message-ID: <493485.rc2886871525@nixpkgs.nixlore.dev>
In-Reply-To: <493485.patch.5c501951d553@nixpkgs.nixlore.dev>
References: <493485@nixpkgs.nixlore.dev> <493485.patch.5c501951d553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493485#discussion_r2886871525
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
> @@ -119,7 +119,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
>  
>    versionCheckProgram = "${placeholder "out"}/bin/bst";
>  
> -  passthru.updateScript = nix-update-script { };
> +  passthru.updateScript = gitUpdater {
> +    ignoredVersions = "*dev*";

`ignoredVersions` uses grep extended regexes (so `.*dev.*` should be needed), but it will match substrings normally, so just do that.

```suggestion
    ignoredVersions = "dev";
```
