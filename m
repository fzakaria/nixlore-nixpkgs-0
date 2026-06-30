From: "abcsds" <abcsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labrecorder: init at 1.17.1
Date: Tue, 30 Jun 2026 08:32:43 +0000
Message-ID: <496260.rc3497306399@nixpkgs.nixlore.dev>
In-Reply-To: <496260.rc3495053032@nixpkgs.nixlore.dev>
References: <496260@nixpkgs.nixlore.dev> <496260.rc3495053032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496260#discussion_r3497306399
X-GitHub-Login: abcsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labrecorder/package.nix b/pkgs/by-name/la/labrecorder/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  postPatch = ''
> +    # Include LSLCMake.cmake from liblsl so the helper functions are available
> +    sed -i '1i include("${liblsl}/lib/cmake/lsl/LSLCMake.cmake")' CMakeLists.txt
> +  '';
> +
> +  cmakeFlags = [
> +    "-DLSL_INSTALL_ROOT=${liblsl}"
> +    "-DCMAKE_PREFIX_PATH=${liblsl}"

You're right. I removed it.
