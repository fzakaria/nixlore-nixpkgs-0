From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] herdr: init at 0.7.0
Date: Tue, 02 Jun 2026 13:50:14 +0000
Message-ID: <518310.rc3341679777@nixpkgs.nixlore.dev>
In-Reply-To: <518310.patch.fd20a35f1ad2@nixpkgs.nixlore.dev>
References: <518310@nixpkgs.nixlore.dev> <518310.patch.fd20a35f1ad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518310#discussion_r3341679777
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/herdr/package.nix b/pkgs/by-name/he/herdr/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  nativeBuildInputs = [ zig_0_15.hook ];
> +
> +  # Upstream's nix/package.nix sets doCheck = false because the Rust test
> +  # suite is covered by herdr's own CI and several tests are flaky inside
> +  # the Nix sandbox (env-dependent shell behavior, parallel test races on
> +  # temp dirs). Match that intent here.
> +  doCheck = false;

I'm not sure I concur with this comment. We generally want tests enabled in nixpkgs because it validates the package in relation to nixpkgs provided dependencies. I understand why upstream would not want these as they may consider it duplicative, but here if we upgrade rust or zig the tests are one way we validate the package still works.

Is it possible to enable these and skip the specific tests that don't work in the sandbox? I would generally expect the mentioned test types to work?
