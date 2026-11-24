From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libadlmidi: init at 1.6.2.1
Date: Tue, 24 Nov 2026 09:03:04 +0000
Message-ID: <592272.rc4677664844@nixpkgs.nixlore.dev>
In-Reply-To: <592272.patch.ce34f25ce756@nixpkgs.nixlore.dev>
References: <592272@nixpkgs.nixlore.dev> <592272.patch.ce34f25ce756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592272#discussion_r4677664844
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libadlmidi/package.nix b/pkgs/by-name/li/libadlmidi/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  ++ lib.optionals withVlcPlugin [ "vlc" ];
> +
> +  # fix path for store
> +  # test fails otherwise
> +  postPatch = ''
> +    substituteInPlace libADLMIDI.pc.in \
> +      --replace-fail "\''${exec_prefix}/@CMAKE_INSTALL_LIBDIR@" "@CMAKE_INSTALL_FULL_LIBDIR@" \
> +      --replace-fail "\''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@" "@CMAKE_INSTALL_FULL_INCLUDEDIR@"

The ideal fix for this needs just afew lines of CMake code: https://github.com/jtojnar/cmake-snips/tree/a9d72829ab0cb42e541c9975e698d6b8282610ed#concatenating-paths-when-building-pkg-config-files (and the section above explains *why* these kinds of concatenations are wrong)

Maybe useful to point that out to upstream?
