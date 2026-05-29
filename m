From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog-7.0: init at 7.0.6, opensearch-2: reinit at 2.19.5
Date: Fri, 29 May 2026 22:05:20 +0000
Message-ID: <508573.rc3327130172@nixpkgs.nixlore.dev>
In-Reply-To: <508573.patch.4432ff3c2ff5@nixpkgs.nixlore.dev>
References: <508573@nixpkgs.nixlore.dev> <508573.patch.4432ff3c2ff5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508573#discussion_r3327130172
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/graylog/graylog.nix b/pkgs/tools/misc/graylog/graylog.nix
> @@ -25,35 +25,41 @@ stdenv.mkDerivation rec {
> [...]
> -  + lib.optionalString (lib.versionOlder version "4.3") ''
> -    cp -r lib $out
> -  ''
> -  + ''
> -    wrapProgram $out/bin/graylogctl $makeWrapperArgs
>    '';
> +  postFixup = ''
> +    wrapProgram $out/bin/graylogctl ''${makeWrapperArgs[@]}

Are we not double wrapping here?
