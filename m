From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: remove some trailing and leading spaces
Date: Sat, 31 Jan 2026 15:01:08 +0000
Message-ID: <485593.rc2749655865@nixpkgs.nixlore.dev>
In-Reply-To: <485593.patch.37a2b8caccff@nixpkgs.nixlore.dev>
References: <485593@nixpkgs.nixlore.dev> <485593.patch.37a2b8caccff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485593#discussion_r2749655865
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -787,18 +787,18 @@ stdenvNoCC.mkDerivation {
> [...]
> -        ccCFlags+=" -B${cc_solib}/lib64"
> +        ccLDFlags="-L${cc_solib}/lib64"
> +        ccCFlags="-B${cc_solib}/lib64"
>        fi
> -      ccLDFlags+=" -L${cc_solib}/lib"
> -      ccCFlags+=" -B${cc_solib}/lib"
> +      ccLDFlags+="''${ccLDFlags:+ }-L${cc_solib}/lib"
> +      ccCFlags+="''${ccCFlags:+ }-B${cc_solib}/lib"

Maybe we could make it an array? This way has a bit of a readability impact.
