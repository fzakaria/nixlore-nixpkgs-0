From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.qlipper: 5.1.2-unstable-2025-07-04 -> 5.1.2-unstable-2025-10-29, fix build
Date: Mon, 27 Oct 2025 12:47:18 +0000
Message-ID: <455203.rc2465529007@nixpkgs.nixlore.dev>
In-Reply-To: <455203.rc2460550704@nixpkgs.nixlore.dev>
References: <455203@nixpkgs.nixlore.dev> <455203.rc2460550704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455203#discussion_r2465529007
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/qlipper/default.nix b/pkgs/desktops/lxqt/qlipper/default.nix
> @@ -21,6 +21,13 @@ stdenv.mkDerivation {
> [...]
>    };
>  
> +  postPatch = ''
> +    # https://github.com/pvanek/qlipper/pull/161
> +    # Maybe upstream wants to remove the use of a private module instead,
> +    # but meanwhile we can do this quick fix:
> +    sed -i "59i find_package(Qt6 COMPONENTS GuiPrivate)" CMakeLists.txt
> +  '';

Just wanted to do a quick fix while giving upstream a chance to weigh in. Since they are responding now, I hope I'll be able to just bump to a new version instead.
