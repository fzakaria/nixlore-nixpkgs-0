From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 22:09:12 +0000
Message-ID: <525997.rc3376642332@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3376616239@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3376616239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3376642332
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protoscan/default.nix b/pkgs/development/python-modules/protoscan/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ThalesGroup";
> +    repo = "prototools";
> +    tag = "prototext-v${version}";
> +    hash = "sha256-atZa25hjH9YE2nkEdZxleH4i+/ETE476TLOvQsm2wos=";
> +  };

Done. All four packages (fdp-scan, protoscan, prototext-codec, and the Rust prototext) now consume the same src from pkgs/by-name/pr/prototools/src.nix. The fetchFromGitHub call exists in exactly one place — future version bumps only need to update src.nix.
