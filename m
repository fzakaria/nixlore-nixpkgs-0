From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.mkDerivation: split out CMake/Meson flag handling
Date: Wed, 27 May 2026 14:35:52 +0000
Message-ID: <518539.rc3311527241@nixpkgs.nixlore.dev>
In-Reply-To: <518539.patch.038cfd576db0@nixpkgs.nixlore.dev>
References: <518539@nixpkgs.nixlore.dev> <518539.patch.038cfd576db0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518539#discussion_r3311527241
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -14,6 +14,46 @@
> [...]
> +      "ppc"
> +    else
> +      platform.uname.processor;
> +
> +  crossFile = builtins.toFile "cross-file.conf" ''
> +    [properties]
> +    bindgen_clang_arguments = ['-target', '${stdenv.targetPlatform.config}']
> +    needs_exe_wrapper = ${boolToString (!stdenv.hostPlatform.canExecute stdenv.targetPlatform)}

buildPlatform has changed to hostPlatform here, but targetPlatform above has stayed the same.  Was that incorrect before and correct now?
