From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.7.12 -> 2.8.0
Date: Wed, 28 Oct 2026 14:29:23 +0000
Message-ID: <577117.rc4401827574@nixpkgs.nixlore.dev>
In-Reply-To: <577117.patch.a3c381642667@nixpkgs.nixlore.dev>
References: <577117@nixpkgs.nixlore.dev> <577117.patch.a3c381642667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577117#discussion_r4401827574
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
> @@ -25,52 +23,36 @@
>    zlib,
>  
>    withKeePassBrowser ? true,
> -  withKeePassBrowserPasskeys ? true,
> +  withKeePassDocs ? true,
>    withKeePassFDOSecrets ? stdenv.hostPlatform.isLinux,
> -  withKeePassKeeShare ? true,
> +  withKeePassMinimal ? false,

This option is unclear. How does it interact with the other optional features? For example, I'd expect `pkgs.keepassxc.override { withKeePassMinimal = true; withKeePassSSHAgent = true;}` to be incompatible, or for one of them to override the other. But it looks like [this isn't checked at build time](https://github.com/keepassxreboot/keepassxc/blob/0491ec6f06e3e0a634eff1e4b744321b10e4e3e6/CMakeLists.txt#L57); the build just force-disables three features if this flag is true. This doesn't seem to be documented upstream. We should probably add assertions (or report upstream) to make sure users can't enable this and any of the conflicting options at the same time.
