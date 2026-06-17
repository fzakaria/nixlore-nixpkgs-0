From: "io12" <io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.supertonic: init at 1.3.1
Date: Wed, 17 Jun 2026 23:26:38 +0000
Message-ID: <530862.rc3432047885@nixpkgs.nixlore.dev>
In-Reply-To: <530862.rc3431114201@nixpkgs.nixlore.dev>
References: <530862@nixpkgs.nixlore.dev> <530862.rc3431114201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530862#discussion_r3432047885
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supertonic/default.nix b/pkgs/development/python-modules/supertonic/default.nix
> @@ -0,0 +1,165 @@
> [...]
> +  ];
> +
> +  optional-dependencies = {
> +    playback = [ sounddevice ];
> +  };
> +
> +  # No tests shipped in the PyPI sdist.
> +  doCheck = false;

Done, but the unit tests are in `passthru.tests` instead of in the main derivation with `doCheck = true`, since they need the model weights and that bloats the build closure a lot.
