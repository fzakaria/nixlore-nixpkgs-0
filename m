From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Thu, 06 Aug 2026 20:48:14 +0000
Message-ID: <481112.rc3731803861@nixpkgs.nixlore.dev>
In-Reply-To: <481112.patch.eac3b505ee1f@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev> <481112.patch.eac3b505ee1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#discussion_r3731803861
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grub2/package.nix b/pkgs/by-name/gr/grub2/package.nix
> @@ -103,505 +111,96 @@ assert lib.asserts.assertMsg (
> [...]
> +        Luckily for us, it doesn't have to be this way. We can re-run `autogen.sh`.
> +      */
> +      (fetchpatch {
> +        name = "03_restore_gfxterm_menu.patch";
> +        url = grubPatch "ca2a91f43bf6e1df23a07c295534f871ddf2d401";
> +        revert = true;
> +        hash = "sha256-nFOoIyJqORY3I/mFGB9rcdpsnUcoUwfsQ7F+TQr4Aps=";
> +      })

These are functional test not runtime graphics modules. Only `gfxterm_menu` is hardcoded by the ISO, so we can just remove that entry and undo the reversal:

```diff
-          "gfxterm_menu"
```
