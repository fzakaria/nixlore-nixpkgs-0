From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pam_pgsql: fix build; unstable-2020-05-05 -> 0-unstable-2025-01-24
Date: Sun, 07 Dec 2025 17:41:52 +0000
Message-ID: <468735.rc2596471746@nixpkgs.nixlore.dev>
In-Reply-To: <468735.patch.0b5235f84123@nixpkgs.nixlore.dev>
References: <468735@nixpkgs.nixlore.dev> <468735.patch.0b5235f84123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468735#discussion_r2596471746
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pam_pgsql/package.nix b/pkgs/by-name/pa/pam_pgsql/package.nix
> @@ -32,11 +34,13 @@ stdenv.mkDerivation {
>      libxcrypt
>    ];
>  
> -  meta = with lib; {
> +  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
> +
> +  meta = {
>      description = "Support to authenticate against PostgreSQL for PAM-enabled appliations";

Spelling error: "appliations" should be "applications".
```suggestion
    description = "Support to authenticate against PostgreSQL for PAM-enabled applications";
```
