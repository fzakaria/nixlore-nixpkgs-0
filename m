From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: 202602 -> 202605
Date: Tue, 16 Jun 2026 16:12:18 +0000
Message-ID: <532363.rc3422298639@nixpkgs.nixlore.dev>
In-Reply-To: <532363.patch.0b5b462ba09e@nixpkgs.nixlore.dev>
References: <532363@nixpkgs.nixlore.dev> <532363.patch.0b5b462ba09e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532363#discussion_r3422298639
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
> @@ -107,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
>        + lib.optionalString (stdenv.hostPlatform.isDarwin) " -Wno-error=macro-redefined";
>      PYTHON_COMMAND = lib.getExe pythonEnv;
>      # trick taken from https://src.fedoraproject.org/rpms/edk2/blob/08f2354cd280b4ce5a7888aa85cf520e042955c3/f/edk2.spec#_319
> -    ${"GCC5_${targetArch}_PREFIX"} = stdenv.cc.targetPrefix;
> +    ${"GCC_${targetArch}_PREFIX"} = stdenv.cc.targetPrefix;

Replaced all GCC5 -> GCC per removal from file.

https://github.com/tianocore/edk2/blob/b03a21a63e3bd001f52c527e5a57feddb53a690b/BaseTools/Conf/tools_def.template#L28
