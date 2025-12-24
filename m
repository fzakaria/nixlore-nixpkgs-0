From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beetcamp: move beets dependency to `nativeBuildInputs`
Date: Wed, 24 Dec 2025 20:12:28 +0000
Message-ID: <473678.rc2646221268@nixpkgs.nixlore.dev>
In-Reply-To: <473678.rc2644975474@nixpkgs.nixlore.dev>
References: <473678@nixpkgs.nixlore.dev> <473678.rc2644975474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473678#discussion_r2646221268
X-GitHub-Login: 9999years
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

You want a separate commit for adding a single test? I mean... okay.
