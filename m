From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] treewide: move NIX_LDFLAGS into env for structuredAttrs (a-k)
Date: Tue, 03 Feb 2026 00:16:39 +0000
Message-ID: <485489.rc2756550426@nixpkgs.nixlore.dev>
In-Reply-To: <485489.patch.52f80264c58c@nixpkgs.nixlore.dev>
References: <485489@nixpkgs.nixlore.dev> <485489.patch.52f80264c58c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485489#discussion_r2756550426
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/cudatext/default.nix b/pkgs/applications/editors/cudatext/default.nix
> @@ -81,7 +81,7 @@ stdenv.mkDerivation rec {
>    ++ lib.optional (widgetset == "gtk3") gtk3
>    ++ lib.optional (widgetset == "qt5") libsForQt5.libqtpas;
>  
> -  NIX_LDFLAGS = "--as-needed -rpath ${lib.makeLibraryPath buildInputs}";
> +  env.NIX_LDFLAGS = "--as-needed -rpath ${lib.makeLibraryPath buildInputs}";

```suggestion
  env.NIX_LDFLAGS = toString [
    "--as-needed"
    "-rpath"
    (lib.makeLibraryPath buildInputs)
  ];
```
