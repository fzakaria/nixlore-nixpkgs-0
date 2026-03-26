From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser{,-bin}: rename old pkg, build from source
Date: Thu, 26 Mar 2026 15:28:24 +0000
Message-ID: <503470.rc2995824215@nixpkgs.nixlore.dev>
In-Reply-To: <503470.rc2991630879@nixpkgs.nixlore.dev>
References: <503470@nixpkgs.nixlore.dev> <503470.rc2991630879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503470#discussion_r2995824215
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mullvad-browser-unwrapped/package.nix b/pkgs/by-name/mu/mullvad-browser-unwrapped/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +    ];
> +    hash = "sha256-hdilSmsD8DSSvY4R7iixFhgl7putQiFl85qqyJG6PjM=";
> +  };
> +in
> +(
> +  (buildMozillaMach {
> +    pname = "mullvad-browser";
> +    inherit version src;

Correct. I finally tried to build on darwin, and it immediately failed because it selected the wrong apple sdk version.
Does this have to have the "esr" suffix? The `--with-base-browser-version` build option is called by upstream with `140.9.0` (without the esr suffix).
