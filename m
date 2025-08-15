From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Full: obsolete and remove
Date: Fri, 15 Aug 2025 00:23:04 +0000
Message-ID: <433833.rc2277993946@nixpkgs.nixlore.dev>
In-Reply-To: <433833.patch.39df3445b6f2@nixpkgs.nixlore.dev>
References: <433833@nixpkgs.nixlore.dev> <433833.patch.39df3445b6f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433833#discussion_r2277993946
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tkinter/default.nix b/pkgs/development/python-modules/tkinter/default.nix
> @@ -1,34 +1,66 @@
> [...]
> +      "-l${tcl.libPrefix}"
> +      "-l${tk.libPrefix}"
> +    ];
> +    TCLTK_CFLAGS = toString [
> +      "-I${lib.getDev tcl}/include"
> +      "-I${lib.getDev tk}/include"
> +    ];
> +  };

This behaves weirdly with various position attributes. Better to `inherit (python.meta) …;` (but as it’s pre-existing, not a blocker of course).
