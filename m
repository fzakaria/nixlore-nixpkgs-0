From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtcreator: added function to compose package with plugins
Date: Sun, 19 Oct 2025 16:59:25 +0000
Message-ID: <438322.rc2443398033@nixpkgs.nixlore.dev>
In-Reply-To: <438322.patch.958ff5d36ebd@nixpkgs.nixlore.dev>
References: <438322@nixpkgs.nixlore.dev> <438322.patch.958ff5d36ebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438322#discussion_r2443398033
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qodeassist-plugin/default.nix b/pkgs/development/libraries/qodeassist-plugin/default.nix
> @@ -14,54 +15,64 @@
> [...]
> -    license = lib.licenses.gpl3Only;
> -    maintainers = [ lib.maintainers.zatm8 ];
> -    platforms = lib.platforms.linux;
> -  };
> -})
> +    passthru.tests = {
> +      test-version = runCommand "${finalAttrs.pname}-test" { } ''
> +        QT_QPA_PLATFORM="offscreen" ${lib.getExe (qtcreator.withPackages [ self ])} --version > $out

You can use `finalAttrs.finalPackage` to avoid the weird `self` thing.
