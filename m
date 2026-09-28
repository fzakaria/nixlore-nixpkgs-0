From: "AlexAntonik" <AlexAntonik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/58] treewide: fix licenses
Date: Mon, 28 Sep 2026 08:32:14 +0000
Message-ID: <567277.rc4120072269@nixpkgs.nixlore.dev>
In-Reply-To: <567277.patch.bef73692a09b@nixpkgs.nixlore.dev>
References: <567277@nixpkgs.nixlore.dev> <567277.patch.bef73692a09b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567277#discussion_r4120072269
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/squawk/package.nix b/pkgs/by-name/sq/squawk/package.nix
> @@ -50,7 +50,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      description = "Linter for PostgreSQL, focused on migrations";
>      homepage = "https://squawkhq.com";
>      changelog = "https://github.com/sbdchd/squawk/blob/v${finalAttrs.version}/CHANGELOG.md";
> -    license = lib.licenses.gpl3Only;
> +    license = with lib.licenses; [

```suggestion
    license = with lib.licenses; OR [
```
As stated in commit message https://github.com/sbdchd/squawk/commit/5354eedcae4aec250aba5d61e61ef35eeae9008c
