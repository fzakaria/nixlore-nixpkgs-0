From: "ArisoN-ext" <ArisoN-ext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv-music: init at 0.29.1
Date: Tue, 29 Sep 2026 22:03:48 +0000
Message-ID: <568278.rc4138809430@nixpkgs.nixlore.dev>
In-Reply-To: <568278.rc4138679430@nixpkgs.nixlore.dev>
References: <568278@nixpkgs.nixlore.dev> <568278.rc4138679430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568278#discussion_r4138809430
X-GitHub-Login: ArisoN-ext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpv-music/package.nix b/pkgs/by-name/mp/mpv-music/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    hash = "sha256-Kqo14AoWNlonST6a7kRw2q8Lz9BrRtm+PTDNYre4rRI=";
> +  };
> +
> +  cargoHash = "sha256-0xypsLjLjJgJ9OPaPlMUE+6TVuJLCj6mR+pwqyoeXYw=";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  buildInputs = [ mpv ];

You're right, `mpv` isn't linked against, so i removed `buildInputs`. I also swapped the `preCheck` PATH hack for `nativeCheckInputs = [ mpv ]` for cleanliness. All tests still pass.
