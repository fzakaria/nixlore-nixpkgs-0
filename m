From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add `doc` output
Date: Wed, 29 Jul 2026 15:16:17 +0000
Message-ID: <546883.rc3675637827@nixpkgs.nixlore.dev>
In-Reply-To: <546883.patch.7f1906bbd400@nixpkgs.nixlore.dev>
References: <546883@nixpkgs.nixlore.dev> <546883.patch.7f1906bbd400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546883#discussion_r3675637827
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -191,6 +191,11 @@ assert withUkify -> (withEfi && withBootloader);
>  assert withRepart -> withCryptsetup;
>  assert withBootloader -> withEfi;
>  
> +# `warn` shoved into an `assert true` to prevent the entire file from being reformatted.
> +assert lib.warnIf (withDocumentation != null) ''
> +  systemd: withDocumentation has been deprecated as documentation is now unconditionally installed in the `doc` output
> +'' true;
> +

Would it be worth a second commit to remove the `assert` and do the necessary reformatting?
