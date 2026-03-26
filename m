From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser{,-bin}: rename old pkg, build from source
Date: Thu, 26 Mar 2026 16:37:54 +0000
Message-ID: <503470.rc2996257349@nixpkgs.nixlore.dev>
In-Reply-To: <503470.rc2991630879@nixpkgs.nixlore.dev>
References: <503470@nixpkgs.nixlore.dev> <503470.rc2991630879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503470#discussion_r2996257349
X-GitHub-Login: whispersofthedawn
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

Nope, --with-base-browser-version uses 15.0.8 (see my comments above with links). I based the suffix off of https://github.com/NixOS/nixpkgs/blob/8750c1a2e30b40d078bd512379d4947cc3474e4f/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-140.nix#L12. I'm unsure of whether omitting it would cause issues.
