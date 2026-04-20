From: "cappuccinocosmico" <cappuccinocosmico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emissary: include necessary dynamic library guis, and 0.3.1 -> 0.4.0
Date: Mon, 20 Apr 2026 03:52:46 +0000
Message-ID: <510027.rc3108147530@nixpkgs.nixlore.dev>
In-Reply-To: <510027.rc3104971921@nixpkgs.nixlore.dev>
References: <510027@nixpkgs.nixlore.dev> <510027.rc3104971921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510027#discussion_r3108147530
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

Yeah I just tried to build this and ran into some problems:
https://github.com/user-attachments/assets/67077626-8f6e-4f4e-9c9c-a1e44136fe32
