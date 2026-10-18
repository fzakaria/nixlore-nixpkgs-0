From: "shamil2" <shamil2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Sun, 18 Oct 2026 19:42:07 +0000
Message-ID: <569770.rc4308453856@nixpkgs.nixlore.dev>
In-Reply-To: <569770.rc4308422658@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.rc4308422658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4308453856
X-GitHub-Login: shamil2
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

I only added that because @graham33 asked earlier if it could be made optional — without the flag, there's no way to turn it off on Linux without overriding installPhase.

But I agree that saving ~500 KiB on an already large closure is negligible. If you and Graham prefer keeping the argument list clean without the extra parameter, I'm completely fine reverting it back to the plain stdenv.hostPlatform.isLinux check.
