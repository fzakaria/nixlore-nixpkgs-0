From: "cappuccinocosmico" <cappuccinocosmico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emissary: include necessary dynamic library guis, and 0.3.1 -> 0.4.0
Date: Tue, 21 Apr 2026 16:11:11 +0000
Message-ID: <510027.rc3118823066@nixpkgs.nixlore.dev>
In-Reply-To: <510027.rc3104971921@nixpkgs.nixlore.dev>
References: <510027@nixpkgs.nixlore.dev> <510027.rc3104971921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510027#discussion_r3118823066
X-GitHub-Login: cappuccinocosmico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emissary/package.nix b/pkgs/by-name/em/emissary/package.nix
> @@ -2,38 +2,62 @@
> [...]
> +    wrapProgram $out/bin/emissary-cli \
> +      --prefix LD_LIBRARY_PATH : ${
> +        lib.makeLibraryPath [
> +          wayland
> +          libxkbcommon
> +          libx11
> +        ]
> +      }

Fixed it this morning. Was using the postInstall hook instead of the postFixup hook.
