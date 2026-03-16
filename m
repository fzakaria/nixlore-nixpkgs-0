From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitleaks: add gitleaks.toml configuration to package outputs
Date: Mon, 16 Mar 2026 18:29:08 +0000
Message-ID: <466763.rc2942175664@nixpkgs.nixlore.dev>
In-Reply-To: <466763.rc2594907441@nixpkgs.nixlore.dev>
References: <466763@nixpkgs.nixlore.dev> <466763.rc2594907441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466763#discussion_r2942175664
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitleaks/package.nix b/pkgs/by-name/gi/gitleaks/package.nix
> @@ -36,6 +36,9 @@ buildGoModule rec {
>    nativeCheckInputs = [ git ];
>  
>    postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    mkdir -p "$out/etc"
> +    cp config/gitleaks.toml $out/etc/gitleaks.toml

Doesn't `useDefault` cover that use case?

```toml
[extend]
useDefault = true
```
