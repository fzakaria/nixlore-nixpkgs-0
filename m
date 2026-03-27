From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn3: 25 -> 27
Date: Fri, 27 Mar 2026 15:37:51 +0000
Message-ID: <503803.rc3001717069@nixpkgs.nixlore.dev>
In-Reply-To: <503803.rc3000413811@nixpkgs.nixlore.dev>
References: <503803@nixpkgs.nixlore.dev> <503803.rc3000413811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503803#discussion_r3001717069
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvpn3/package.nix b/pkgs/by-name/op/openvpn3/package.nix
> @@ -23,29 +24,48 @@
> [...]
> +    repo = "fmt";
> +    tag = "11.2.0";
> +    hash = "sha256-sAlU5L/olxQUYcv8euVYWTTB8TrVeQgXLHtXy8IMEnU=";
> +  };
> +  libfmt-meson-patch = fetchurl {
> +    url = "https://wrapdb.mesonbuild.com/v2/fmt_11.2.0-1/get_patch";
> +    hash = "sha256-ZFvxwzWiRgi0s08W7RC5I3u7ATFIhmj7hkVCAiOeCGw=";
> +  };

Do you mean fixed upstream as applying this meson patch to `fmt`? Or fixed upstream as allowing to specify this dependency without needing it to build it as a meson subproject? If you mean the latter, do you have any examples of that working transparently in nixpkgs? I saw this as a pretty common setup for meson subprojects.
