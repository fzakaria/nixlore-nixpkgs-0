From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ytui-music: 2.0.0-rc1 -> 2.0.0-rc1-unstable-2025-03-03 after unbreak
Date: Fri, 14 Nov 2025 11:47:06 +0000
Message-ID: <461301.rc2527217984@nixpkgs.nixlore.dev>
In-Reply-To: <461301.patch.e4e8a84ed1d6@nixpkgs.nixlore.dev>
References: <461301@nixpkgs.nixlore.dev> <461301.patch.e4e8a84ed1d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461301#discussion_r2527217984
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/ytui-music/package.nix b/pkgs/by-name/yt/ytui-music/package.nix
> @@ -54,11 +62,34 @@ rustPlatform.buildRustPackage rec {
>      runHook postInstallCheck
>    '';
>  
> -  meta = with lib; {
> +  passthru = {
> +    updateScript = _experimental-update-script-combinators.sequence [
> +      (unstableGitUpdater {
> +        tagFormat = "v[0-9.]*";

```suggestion
        tagFormat = "v[0-9]*";
```

This is not regex as using nix-update-script. So I should remove `.`
