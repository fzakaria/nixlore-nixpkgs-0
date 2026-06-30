From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: add enableFIPS feature
Date: Tue, 30 Jun 2026 21:52:34 +0000
Message-ID: <453273.rc3502042824@nixpkgs.nixlore.dev>
In-Reply-To: <453273.patch.6a58c6ab0352@nixpkgs.nixlore.dev>
References: <453273@nixpkgs.nixlore.dev> <453273.patch.6a58c6ab0352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453273#discussion_r3502042824
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -277,6 +287,29 @@ let
>          patchShebangs util
>        '';
>  
> +      doInstallCheck = enableFIPS;
> +      installCheckPhase = lib.optionalString enableFIPS ''

This suggestion may not work, but in principle, this PR shouldn't cause everything to rebuild because it's only adding a feature flag that defaults to false, right? I think this line is the only reason that it does trigger rebuilds, and I think you could fix that with:
```suggestion
      ${if enableFIPS then "installCheckPhase" else null} = ''
```
