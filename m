From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talosctl: Add withQemu parameter
Date: Sun, 16 Aug 2026 17:07:10 +0000
Message-ID: <547188.rc3792298343@nixpkgs.nixlore.dev>
In-Reply-To: <547188.rc3792228117@nixpkgs.nixlore.dev>
References: <547188@nixpkgs.nixlore.dev> <547188.rc3792228117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547188#discussion_r3792298343
X-GitHub-Login: afh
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

Agreed, `withQemu` being `false` by default maintains the current behaviour of `talosctl` in nixpkgs and avoids increasing the closure size unreasonably.

I checked talosctl briefly if it can be compiled without qemu support for consistency, but did not find anything promising on first glance 🤷.
