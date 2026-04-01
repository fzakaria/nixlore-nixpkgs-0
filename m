From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbase91: init at 0.3.3
Date: Wed, 01 Apr 2026 16:20:05 +0000
Message-ID: <504524.rc3023156351@nixpkgs.nixlore.dev>
In-Reply-To: <504524.rc3023062752@nixpkgs.nixlore.dev>
References: <504524@nixpkgs.nixlore.dev> <504524.rc3023062752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504524#discussion_r3023156351
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbase91/package.nix b/pkgs/by-name/li/libbase91/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +        else
> +          "-shared -Wl,-soname,libbase91.so";
> +    in
> +    ''
> +      $CC -O2 -fPIC ${sharedFlags} -o ${sharedLib} base91.c
> +      $CC -O2 -c base91.c -o base91.o
> +      $AR crs libbase91.a base91.o
> +    '';

Fixed: added `runHook preBuild`/`runHook postBuild` around the compile commands.
