From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jiratui: init at 1.1.0
Date: Sat, 20 Sep 2025 16:26:18 +0000
Message-ID: <442025.rc2365703744@nixpkgs.nixlore.dev>
In-Reply-To: <442025.patch.5c877f727e1e@nixpkgs.nixlore.dev>
References: <442025@nixpkgs.nixlore.dev> <442025.patch.5c877f727e1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442025#discussion_r2365703744
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-settings/default.nix b/pkgs/development/python-modules/pydantic-settings/default.nix
> @@ -53,8 +54,14 @@ let
> [...]
> +    passthru = {
> +      tests = {
> +        pytest = self.overridePythonAttrs { doCheck = true; };
> +      };
> +
> +      optional-dependencies = {
> +        yaml = [ pyyaml ];
> +      };

Move this out of passthru.
