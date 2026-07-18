From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiro-cli: fix wayland clipboard access
Date: Sat, 18 Jul 2026 15:30:31 +0000
Message-ID: <538755.rc3608642688@nixpkgs.nixlore.dev>
In-Reply-To: <538755.patch.f6a8fdbda25d@nixpkgs.nixlore.dev>
References: <538755@nixpkgs.nixlore.dev> <538755.patch.f6a8fdbda25d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538755#discussion_r3608642688
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiro-cli/package.nix b/pkgs/by-name/ki/kiro-cli/package.nix
> @@ -3,10 +3,17 @@
> [...]
>    xz,
>    bzip2,
> +  wl-clipboard,
> +  # On Wayland, kiro-cli shells out to wl-clipboard (wl-copy/wl-paste) for
> +  # clipboard access. Enabling this puts wl-clipboard on the runtime PATH so
> +  # clipboard support works out of the box under Wayland sessions. Has no
> +  # effect on Darwin.
> +  waylandSupport ? true,

this should simplify the logic
```suggestion
  waylandSupport ? stdenv.hostPlatform.isLinux,
```
