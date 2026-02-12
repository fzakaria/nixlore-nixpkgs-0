From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remarkable-remember: init at 1.8.2
Date: Thu, 12 Feb 2026 12:20:14 +0000
Message-ID: <489765.rc2798589364@nixpkgs.nixlore.dev>
In-Reply-To: <489765.patch.190dc84a8f9a@nixpkgs.nixlore.dev>
References: <489765@nixpkgs.nixlore.dev> <489765.patch.190dc84a8f9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489765#discussion_r2798589364
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/remarkable-remember/package.nix b/pkgs/by-name/re/remarkable-remember/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/ds160/remarkable-remember";
> +    description = "A cross-platform management application for your reMarkable tablet.";
> +    license = licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      MeRayORG
> +    ];
> +  };

Description should follow the following rule (see [#meta-attributes](https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes)):
- Not start with the definite or an indefinite article.
- Not end with a period (or any punctuation for that matter).
```suggestion
  meta = {
    homepage = "https://github.com/ds160/remarkable-remember";
    description = "Cross-platform management application for your reMarkable tablet";
    license = lib.licenses.mit;
    maintainers = with lib.lib.maintainers; [
      MeRayORG
    ];
  };
```
