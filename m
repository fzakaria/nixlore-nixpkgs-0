From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Thu, 16 Jul 2026 14:12:17 +0000
Message-ID: <481112.rc3596185492@nixpkgs.nixlore.dev>
In-Reply-To: <481112.patch.eac3b505ee1f@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev> <481112.patch.eac3b505ee1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#discussion_r3596185492
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grub2/package.nix b/pkgs/by-name/gr/grub2/package.nix
> @@ -103,498 +111,85 @@ assert lib.asserts.assertMsg (
> [...]
> +        I want to mention that dead code gets automatically removed by the bootstrapper.
> +        This would include files like `grub-core/tests/gfxterm_menu.c`.
> +
> +        Luckily for us, it doesn't have to be this way. We can re-run `autogen.sh`.
> +      */
> +      (fetchpatch {
> +        name = "03_restore_gfxterm_menu.patch";
> +        url = grubPatch "ca2a91f43bf6e1df23a07c295534f871ddf2d401";

This patches mentions:

```
+ * These tests fail depending on the version of unifont. As we don't distribute
+ * our own unifont it fails for most users. Disable them so that they don't mask
+ * real failures. They can be reinstated once we solve unifont problem.
```

I see that this package depends on `unifont`, so it sounds like this will work for us.

I have added a gfxterm test in https://github.com/NixOS/nixpkgs/pull/542581 to give us more confidence.
