From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amiberry: 5.7.4 -> 8.1.5
Date: Sun, 19 Apr 2026 08:16:21 +0000
Message-ID: <500194.rc3106490548@nixpkgs.nixlore.dev>
In-Reply-To: <500194.rc3106480560@nixpkgs.nixlore.dev>
References: <500194@nixpkgs.nixlore.dev> <500194.rc3106480560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500194#discussion_r3106490548
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amiberry/package.nix b/pkgs/by-name/am/amiberry/package.nix
> @@ -2,95 +2,70 @@
> [...]
> -  # preventing that fallback.
> +  # https://github.com/BlitterStudio/amiberry/wiki/Amiberry-directories
> +  postPatch = ''
> +    substituteInPlace cmake/SourceFiles.cmake \
> +      --replace-fail "\''${CMAKE_INSTALL_FULL_DATADIR}/\''${PROJECT_NAME}" "$out"
> +  '';
> +
>    installPhase = ''

This program has a startup procedure that copies certain data files including bundled test rom file to ~/Amiberry/. This substitution sets "AMIBERRY_DATADIR", without it the logic [here](https://github.com/BlitterStudio/amiberry/blob/v7.1.1/src/osdep/amiberry.cpp#L4014) will fail which causes the program to not know where to copy the data from.
I think prior to this PR the derivation used the `wrapProgram` to handle this. I just found out it can be simplified with the newer upstream changes.
