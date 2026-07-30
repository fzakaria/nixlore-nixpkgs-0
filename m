From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.clarabel: enable tests
Date: Thu, 30 Jul 2026 22:54:51 +0000
Message-ID: <543381.rc3686809870@nixpkgs.nixlore.dev>
In-Reply-To: <543381.patch.d40e5f39f6de@nixpkgs.nixlore.dev>
References: <543381@nixpkgs.nixlore.dev> <543381.patch.d40e5f39f6de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543381#discussion_r3686809870
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clarabel/default.nix b/pkgs/development/python-modules/clarabel/default.nix
> @@ -41,21 +42,20 @@ buildPythonPackage rec {
> [...]
> -    runHook postCheck
>    '';
>  
>    passthru.updateScript = nix-update-script { };
>  
>    meta = {
> -    changelog = "https://github.com/oxfordcontrol/Clarabel.rs/releases/tag/v${version}/CHANGELOG.md";
> +    changelog = "https://github.com/oxfordcontrol/Clarabel.rs/releases/tag/v${finalAttrs.version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/oxfordcontrol/Clarabel.rs/releases/tag/${finalAttrs.src.tag}/CHANGELOG.md";
```
