From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: add C++ modules to godot and godot-mono
Date: Mon, 09 Mar 2026 15:29:19 +0000
Message-ID: <497034.rc2906183956@nixpkgs.nixlore.dev>
In-Reply-To: <497034.patch.3687784c2a68@nixpkgs.nixlore.dev>
References: <497034@nixpkgs.nixlore.dev> <497034.patch.3687784c2a68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497034#discussion_r2906183956
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
> @@ -401,65 +408,79 @@ let
> [...]
> +            echo "Copying custom Godot modules to writable build directory..."
> +            mkdir -p "$NIX_BUILD_TOP/godot-modules"
> +            ${lib.concatMapStringsSep "\n" (m: ''
> +              cp -r --no-preserve=mode \
> +                ${m}/share/godot/modules/. \
> +                "$NIX_BUILD_TOP/godot-modules/"
> +            '') godotModules}
> +            chmod -R u+w "$NIX_BUILD_TOP/godot-modules"

Is this writeable because scons puts object files in there?
