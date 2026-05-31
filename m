From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sun, 31 May 2026 09:04:24 +0000
Message-ID: <461881.rc3329967349@nixpkgs.nixlore.dev>
In-Reply-To: <461881.rc3329950616@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.rc3329950616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3329967349
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc/package.nix b/pkgs/by-name/po/polymc/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +      ++ additionalBinaries;
> +    in
> +    [
> +      "--prefix POLYMC_JAVA_PATHS : ${lib.makeSearchPath "bin/java" jdks}"
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [
> +      "--set LD_LIBRARY_PATH ${addDriverRunpath.driverLink}/lib:${lib.makeLibraryPath runtimeLibs}:${mangohud}/lib/mangohud"
> +      "--prefix PATH : ${lib.makeBinPath runtimeBins}"

If I do all:
```
structuredAttrs is enabled
wrapping Qt applications in /nix/store/m5f01kd24qkmg75lyr9i70mn09hczks1-polymc/bin /nix/store/m5f01kd24qkmg75lyr9i70mn09hczks1-polymc/sbin /nix/store/m5f01kd24qkmg75lyr9i70mn09hczks1-polymc/libexec /nix/store/m5f01kd24qkmg75lyr9i70mn09hczks1-polymc/Applica>
wrapping /nix/store/m5f01kd24qkmg75lyr9i70mn09hczks1-polymc/bin/polymc -> /nix/store/qh9yssrybkglvvf7k250n9ryl1lx6lky-polymc-unwrapped-7.0-unstable-2026-03-04/bin/polymc
<stdin>: In function 'main':
<stdin>:61:6: error: #error makeCWrapper: Unknown argument /nix/store/ip1kxiyrb3zhv27fwlmqbixb9bfkpdx4-qtbase-6.11.0-only-plugins-qml/lib/qt-6/plugins
```
