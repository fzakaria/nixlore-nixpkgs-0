From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Thu, 25 Sep 2025 11:37:13 +0000
Message-ID: <444470.rc2378793904@nixpkgs.nixlore.dev>
In-Reply-To: <444470.patch.50399c0115f6@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.patch.50399c0115f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2378793904
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/cygwin/newlib-cygwin/default.nix b/pkgs/os-specific/cygwin/newlib-cygwin/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    "out"
> +    "bin"
> +    "dev"
> +    "man"
> +  ];
> +
> +  patches =
> +    newlib-cygwin-headers.patches

This sort of thing is getting a bit action-at-a-distance.  Perhaps an override interface would work better here too — a flag that controls whether just the headers are built or not?
