From: "I-Al-Istannen" <I-Al-Istannen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] securo: init at 0.23.0, nixos/securo: init module, nixos/tests/securo: init tests
Date: Tue, 20 Oct 2026 21:44:43 +0000
Message-ID: <533641.rc4330669922@nixpkgs.nixlore.dev>
In-Reply-To: <533641.patch.1d248674315e@nixpkgs.nixlore.dev>
References: <533641@nixpkgs.nixlore.dev> <533641.patch.1d248674315e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533641#discussion_r4330669922
X-GitHub-Login: I-Al-Istannen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/securo/package.nix b/pkgs/by-name/se/securo/package.nix
> @@ -0,0 +1,176 @@
> [...]
> +  };
> +
> +  # TODO: drop these overrides once fastapi-users and
> +  # fastapi-users-db-sqlalchemy land in nixpkgs.
> +  # https://github.com/NixOS/nixpkgs/pull/487106
> +  py = python3.override {
> +    packageOverrides = self: super: {
> +      fastapi-users = self.buildPythonPackage rec {

You might need to relax `pwdlib`? Not sure tbh.
