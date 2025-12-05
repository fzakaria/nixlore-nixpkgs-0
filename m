From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nzbhydra2: build JAR from source
Date: Fri, 05 Dec 2025 10:00:04 +0000
Message-ID: <467584.rc2592091234@nixpkgs.nixlore.dev>
In-Reply-To: <467584.patch.0eda65a462ab@nixpkgs.nixlore.dev>
References: <467584@nixpkgs.nixlore.dev> <467584.patch.0eda65a462ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467584#discussion_r2592091234
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nz/nzbhydra2/package.nix b/pkgs/by-name/nz/nzbhydra2/package.nix
> @@ -1,39 +1,85 @@
> [...]
> +      "generic-release"
> +      "linux-amd64-release"
> +      "linux-arm64-release"
> +      "windows-release"
> +    ]
> +  }";
> +in
> +maven.buildMavenPackage rec {

I'd go with the `finalAttrs` pattern here unless unsupported, as per https://github.com/NixOS/nixpkgs/issues/315337
