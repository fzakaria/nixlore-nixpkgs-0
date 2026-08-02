From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add `doc` output
Date: Sun, 02 Aug 2026 00:17:15 +0000
Message-ID: <546883.rc3696991962@nixpkgs.nixlore.dev>
In-Reply-To: <546883.patch.7f1906bbd400@nixpkgs.nixlore.dev>
References: <546883@nixpkgs.nixlore.dev> <546883.patch.7f1906bbd400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546883#discussion_r3696991962
X-GitHub-Login: nikstur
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

Remove this assert, it's unnecessary. Seem my comment above.
