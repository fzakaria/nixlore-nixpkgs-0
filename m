From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Sun, 18 Oct 2026 20:58:39 +0000
Message-ID: <569770.rc4308706835@nixpkgs.nixlore.dev>
In-Reply-To: <569770.rc4308422658@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.rc4308422658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4308706835
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -4,15 +4,18 @@
> [...]
>    ripgrep,
>    sysctl,
> -  installShellFiles,
>    versionCheckHook,
> +  wayland,
>    writableTmpDirAsHomeHook,
> +
> +  waylandSupport ? stdenv.hostPlatform.isLinux,

Yes I think the usage was already conditional for Linux so making it optional here won't have an effect. If the wayland closure is really so small and has few dependencies then I agree it's not worth doing, or it could be addressed in a follow up if problems are reported.
