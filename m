From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnat{13, 14, 15, 16}, gprbuild, gprbuild-boot, gnatcoll, gpr2, alire, gnatprove: fix build on aarch64-darwin
Date: Fri, 21 Aug 2026 05:02:55 +0000
Message-ID: <539937.rc3827390706@nixpkgs.nixlore.dev>
In-Reply-To: <539937.rc3734820674@nixpkgs.nixlore.dev>
References: <539937@nixpkgs.nixlore.dev> <539937.rc3734820674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539937#discussion_r3827390706
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gprbuild/default.nix b/pkgs/development/ada-modules/gprbuild/default.nix
> @@ -30,11 +30,17 @@ stdenv.mkDerivation {
> [...]
> +      stdenv.hostPlatform.config;
> +
>    makeFlags = [
>      "ENABLE_SHARED=${lib.boolToYesNo (!stdenv.hostPlatform.isStatic)}"
>      "PROCESSORS=$(NIX_BUILD_CORES)"
>      # confusingly, for gprbuild --target is autoconf --host
> -    "TARGET=${stdenv.hostPlatform.config}"
> +    "TARGET=${target}"

> These changes feel like they belong in a separate commit to the changes to the bootstrap packaging.

This has been removed in the newer version now that the `config.gcc` patch resolved the trampolines issue.
