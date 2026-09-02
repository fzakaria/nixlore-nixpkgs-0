From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbrr: init at 0.4.0
Date: Wed, 02 Sep 2026 17:09:33 +0000
Message-ID: <557438.rc3916684886@nixpkgs.nixlore.dev>
In-Reply-To: <557438.rc3886132194@nixpkgs.nixlore.dev>
References: <557438@nixpkgs.nixlore.dev> <557438.rc3886132194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557438#discussion_r3916684886
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbrr/package.nix b/pkgs/by-name/up/upbrr/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +    "-X main.version=${finalAttrs.version}"
> +    "-X main.buildIdentifier="
> +  ];
> +
> +  # One of the tests that is executed checks path redaction from the logs, and
> +  # expects TMPDIR to be in /tmp. Since nix sets it inside the nix build
> +  # directory, we can not execute the tests without breaking it.
> +  doCheck = false;

Perhaps upstream would be amenable to a patch removing the hard-coded `/tmp` path?...
