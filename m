From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flet-client-flutter: 0.80.0 -> 0.85.3
Date: Mon, 10 Aug 2026 08:59:53 +0000
Message-ID: <540737.rc3748039272@nixpkgs.nixlore.dev>
In-Reply-To: <540737.patch.1a12431333ee@nixpkgs.nixlore.dev>
References: <540737@nixpkgs.nixlore.dev> <540737.patch.1a12431333ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540737#discussion_r3748039272
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/package-source-builders/rive_native/default.nix b/pkgs/development/compilers/dart/package-source-builders/rive_native/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    runHook preInstall
> +
> +    cp -r . $out
> +    chmod -R u+w $out
> +
> +    # layout expected by linux/CMakeLists.txt: linux/bin/lib/release/*.a
> +    mkdir -p $out/linux/bin
> +    unzip -qo ${artifacts} -d $out/linux/bin

Even if we don't switch to `fetchZip` for some reason, this is part of the `unpackPhase` not `installPhase`.
