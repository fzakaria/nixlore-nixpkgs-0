From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbrr: init at 0.4.0
Date: Sat, 29 Aug 2026 09:16:39 +0000
Message-ID: <557438.rc3886132194@nixpkgs.nixlore.dev>
In-Reply-To: <557438.patch.ea9dc6dec0c4@nixpkgs.nixlore.dev>
References: <557438@nixpkgs.nixlore.dev> <557438.patch.ea9dc6dec0c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557438#discussion_r3886132194
X-GitHub-Login: undefined-landmark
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

In `qui`, the env var TMPDIR is set: https://github.com/NixOS/nixpkgs/blob/413a9b88e4284b6f118f8e565b3442ade07336ae/pkgs/by-name/qu/qui/package.nix#L75 I tried this locally, but there are still some tests failing...
