From: "ArmelClo" <ArmelClo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] phosh: 0.44.1 -> 0.48.0
Date: Tue, 26 Aug 2025 17:13:25 +0000
Message-ID: <433732.rc2301630782@nixpkgs.nixlore.dev>
In-Reply-To: <433732.rc2301337537@nixpkgs.nixlore.dev>
References: <433732@nixpkgs.nixlore.dev> <433732.rc2301337537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433732#discussion_r2301630782
X-GitHub-Login: ArmelClo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix b/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
> @@ -20,19 +20,34 @@
> [...]
> +  # Derived from subprojects/gvc.wrap
> +  gvc = fetchFromGitLab {
> +    domain = "gitlab.gnome.org";
> +    owner = "GNOME";
> +    repo = "libgnome-volume-control";
> +    rev = "5f9768a2eac29c1ed56f1fbb449a77a3523683b6";
> +    hash = "sha256-gdgTnxzH8BeYQAsvv++Yq/8wHi7ISk2LTBfU8hk12NM=";
> +  };

In libgnome-volume-control and gvdb it is stated that:

> libgnome-volume-control is a copy library that's supposed to be used as a git sub-module

> The code is intended to be pulled into projects as a submodule/subproject, and it is not shipped as a separately compiled library.

And there is an assert in libgnome-volume-control's [meson.build](https://gitlab.gnome.org/GNOME/libgnome-volume-control/-/blob/5f9768a2eac29c1ed56f1fbb449a77a3523683b6/meson.build)
`assert(meson.is_subproject(), 'This project is only intended to be used as a subproject!')`

I can bypass it, but I'm not sure if I should package them because upstream maintainers don't intend that ?
