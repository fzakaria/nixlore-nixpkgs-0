From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] depmod: add override option
Date: Thu, 09 Oct 2025 09:19:14 +0000
Message-ID: <426290.rc2416114943@nixpkgs.nixlore.dev>
In-Reply-To: <426290.patch.9c649a40078c@nixpkgs.nixlore.dev>
References: <426290@nixpkgs.nixlore.dev> <426290.patch.9c649a40078c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426290#discussion_r2416114943
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kmod/depmod-config-generator.nix b/pkgs/os-specific/linux/kmod/depmod-config-generator.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +      # check if the set modulePath of an entry exists in the aggregator environment (`modules`). If not, throw an error
> +      checkModuleRelativePathIsInStore =
> +        x:
> +        let
> +          moduleStorePath = "${x.modulePackage}" + "/lib/modules/${kernelVersion}" + "/${x.modulePath}";
> +        in
> +        lib.throwIfNot (builtins.pathExists moduleStorePath) "${moduleStorePath} does not exist in store" x;

This is IFD. We cannot do this check in Nix evaluation. If we're going to check this at all, it has to be at build time, when we can actually see the files in the output of a derivation. We cannot see those at eval time without IFD, which we are not allowed to use in nixpkgs.

**This is the main thing I'm blocking this PR on.**
