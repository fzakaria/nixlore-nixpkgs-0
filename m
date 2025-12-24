From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beetcamp: move beets dependency to `nativeBuildInputs`
Date: Wed, 24 Dec 2025 07:06:34 +0000
Message-ID: <473678.rc2644975474@nixpkgs.nixlore.dev>
In-Reply-To: <473678.patch.a50d2a7f7cca@nixpkgs.nixlore.dev>
References: <473678@nixpkgs.nixlore.dev> <473678.patch.a50d2a7f7cca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473678#discussion_r2644975474
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beetcamp/default.nix b/pkgs/development/python-modules/beetcamp/default.nix
> @@ -58,7 +61,16 @@ buildPythonPackage {
> [...]
> +    updateScript = nix-update-script { };
> +    tests = {
> +      beets-with-beetcamp = beets.override {
> +        pluginOverrides = {
> +          beetcamp.enable = true;
> +        };
> +      };
> +    };

This change is nice and should be in a separate commit.
