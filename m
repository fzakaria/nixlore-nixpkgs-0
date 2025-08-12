From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamma-launcher: init at 2.5
Date: Tue, 12 Aug 2025 13:09:03 +0000
Message-ID: <430510.rc2269794156@nixpkgs.nixlore.dev>
In-Reply-To: <430510.patch.d24a50147c89@nixpkgs.nixlore.dev>
References: <430510@nixpkgs.nixlore.dev> <430510.patch.d24a50147c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430510#discussion_r2269794156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-unrar/default.nix b/pkgs/development/python-modules/python-unrar/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  patches = [
> +    (replaceVars ./use_nix_unrar_path.patch {
> +      unrar_lib_path = "${unrar}/lib/libunrar.so";

Has the library darwin support? if not meta.platforms should be adjusted accordingly or .so replaced with stdenv.hostPlatform.extensions.sharedLibrary
