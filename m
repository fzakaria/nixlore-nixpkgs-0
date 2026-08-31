From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bb-launcher: init at 16.12
Date: Mon, 31 Aug 2026 19:29:17 +0000
Message-ID: <553579.rc3897680739@nixpkgs.nixlore.dev>
In-Reply-To: <553579.rc3897544656@nixpkgs.nixlore.dev>
References: <553579@nixpkgs.nixlore.dev> <553579.rc3897544656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553579#discussion_r3897680739
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bb/bb-launcher/package.nix b/pkgs/by-name/bb/bb-launcher/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +    ./unbundle-externals.patch
> +  ]
> +  # BB_Launcher otherwise only runs builds the user picks in its file dialog or
> +  # downloads through it, and those downloads are dynamically linked binaries.
> +  # Selecting a /nix/store path by hand would go stale quickly.
> +  # This patch injects ${shadps4} if the set one either doesn't exist, or is a
> +  # /nix/store path (which may be stale by now).
> +  # If a user doesn't want that, they can simply do `bb-launcher.override { shadps4 = null; }`

Yes; normally you need to manually set a path for the shadps4 executable it should use in the UI.
I'd assume most people installing this via nix will also be installing shadps4 via nix, and hand-selecting a store path is not great all around.
