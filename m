From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.wtforms: 3.2.1 -> 3.3.2
Date: Wed, 09 Dec 2026 15:30:15 +0000
Message-ID: <578423.rc4858995340@nixpkgs.nixlore.dev>
In-Reply-To: <578423@nixpkgs.nixlore.dev>
References: <578423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578423#discussion_r4858995340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209153015.885tIacRVKiFWNTqiKl6I4E3myNgOYg_o9uzmF4TB6U@z>

> diff --git a/pkgs/by-name/pg/pgadmin4/package.nix b/pkgs/by-name/pg/pgadmin4/package.nix
> @@ -27,7 +27,23 @@ let
> [...]
>    # this also makes potential future overrides easier
> -  pythonPackages = python3.pkgs.overrideScope (final: prev: { });
> +  pythonPackages = python3.pkgs.overrideScope (
> +    final: prev: {
> +      # Flask 5.9.4 is not yet compatible with pgadmin <= 9.19
> +      # see https://github.com/pgadmin-org/pgadmin4/pull/10933/changes/5d2b52b508d2f29ced846a550a983e94cbfc4afe
> +      flask-security = prev.flask-security.overridePythonAttrs (oldAttrs: {
> +        version = "5.8.4";

Can we do another PR and update it rather than using overridePythonAttrs?
