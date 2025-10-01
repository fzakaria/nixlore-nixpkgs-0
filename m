From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnotify: 0.8.6 -> 0.8.7
Date: Wed, 01 Oct 2025 07:47:41 +0000
Message-ID: <447288.rc2393736713@nixpkgs.nixlore.dev>
In-Reply-To: <447288.patch.ccbbeaa03281@nixpkgs.nixlore.dev>
References: <447288@nixpkgs.nixlore.dev> <447288.patch.ccbbeaa03281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447288#discussion_r2393736713
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnotify/package.nix b/pkgs/by-name/li/libnotify/package.nix
> @@ -29,11 +30,20 @@ stdenv.mkDerivation rec {
> [...]
> +      url = "https://gitlab.gnome.org/GNOME/libnotify/-/commit/13de65ad2a76255ffde5d6da91d246cd7226583b.patch";
> +      hash = "sha256-a1wiUQnrncPqL2OTY1sUWyvVcoI54bXPvkIkZAcC6kI=";
> +    })
> +  ];
> +
>    mesonFlags = [
> -    # disable tests as we don't need to depend on GTK (2/3)
> +    # disable tests as we don't need to depend on GTK 4

Only two non-interactive tests now depend on GTK and they will be disabled if the environment does not contain xvfb-run. But currently, the `tests` flag still pulls in GTK 4. Until that is made optional, probably best to keep disabling them. And the tests will still require `dbus-run-session` and `dbusmock`, not sure if we want to introduce the latter into the closure.
