From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libadlmidi: init at 1.6.2.1
Date: Tue, 24 Nov 2026 09:04:13 +0000
Message-ID: <592272.rc4677676209@nixpkgs.nixlore.dev>
In-Reply-To: <592272.patch.ce34f25ce756@nixpkgs.nixlore.dev>
References: <592272@nixpkgs.nixlore.dev> <592272.patch.ce34f25ce756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592272#discussion_r4677676209
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libadlmidi/package.nix b/pkgs/by-name/li/libadlmidi/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  # fix path for store
> +  # test fails otherwise
> +  postPatch = ''
> +    substituteInPlace libADLMIDI.pc.in \
> +      --replace-fail "\''${exec_prefix}/@CMAKE_INSTALL_LIBDIR@" "@CMAKE_INSTALL_FULL_LIBDIR@" \
> +      --replace-fail "\''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@" "@CMAKE_INSTALL_FULL_INCLUDEDIR@"
> +    substituteInPlace test/wopl-file/wopl_file.cpp \
> +      --replace-fail '"fm_banks/wopl_files/lostvik.wopl"' '"fm_banks/wopl_files/Unused/lostvik.wopl"'

Seems like upstream's CI doesn't run tests? Would be good to submit this upstream.
