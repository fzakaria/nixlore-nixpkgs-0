From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flet-client-flutter: 0.80.0 -> 0.85.3
Date: Wed, 12 Aug 2026 13:27:30 +0000
Message-ID: <540737.rc3766818305@nixpkgs.nixlore.dev>
In-Reply-To: <540737.rc3748013219@nixpkgs.nixlore.dev>
References: <540737@nixpkgs.nixlore.dev> <540737.rc3748013219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540737#discussion_r3766818305
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/package-source-builders/rive_native/default.nix b/pkgs/development/compilers/dart/package-source-builders/rive_native/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    mkdir -p $out/linux/bin
> +    unzip -qo ${artifacts} -d $out/linux/bin
> +
> +    # Skip `dart run rive_native:setup` (network) during CMake; libs are vendored.
> +    touch $out/linux/rive_marker_linux_development
> +
> +    runHook postInstall
> +  '';

Added `meta` on the source builder (`description`, `homepage`, `license`, `sourceProvenance = binaryNativeCode`).
