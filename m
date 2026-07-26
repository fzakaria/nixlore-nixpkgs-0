From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrus: update dependencies, set mainProgram, add pillow-jxl-plugin
Date: Sun, 26 Jul 2026 17:43:33 +0000
Message-ID: <543307.rc3653058724@nixpkgs.nixlore.dev>
In-Reply-To: <543307.patch.4cb2a3be50c2@nixpkgs.nixlore.dev>
References: <543307@nixpkgs.nixlore.dev> <543307.patch.4cb2a3be50c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543307#discussion_r3653058724
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pillow-jxl-plugin/default.nix b/pkgs/development/python-modules/pillow-jxl-plugin/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  cargoDeps = rustPlatform.importCargoLock { lockFile = ./Cargo.lock; };
> +
> +  dependencies = [
> +    packaging
> +    pillow
> +  ];
> +
> +  doCheck = false;

Enabling the tests would require `openexr` and `pyexiv2`, which is different to `py3exiv2`. They are currently not nixpkgs. I will create PRs to add them.
