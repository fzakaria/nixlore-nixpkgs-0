From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talosctl: Add withQemu parameter
Date: Sun, 16 Aug 2026 16:31:26 +0000
Message-ID: <547188.rc3792228117@nixpkgs.nixlore.dev>
In-Reply-To: <547188.patch.7d3368be55d2@nixpkgs.nixlore.dev>
References: <547188@nixpkgs.nixlore.dev> <547188.patch.7d3368be55d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547188#discussion_r3792228117
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/talosctl/package.nix b/pkgs/by-name/ta/talosctl/package.nix
> @@ -4,7 +4,10 @@
>    buildGoModule,
>    fetchFromGitHub,
>    installShellFiles,
> +  makeWrapper,
>    versionCheckHook,
> +  withQemu ? true,

I just had a look and having `withQemu = true` increases the closure size of talosctl by about ~1300%. E.g. systemd, gtk, X and wayland etc. are pulled in as dependencies. Hence, I'll actually argue that `withQemu` should be set to false by default. 

I know it's annoying for you in terms of cache misses, but you are welcome to open another PR with an alias like `talosctl-qemu` to all-packages.nix. I don't have commit bit, so I won't be able to merge such.
