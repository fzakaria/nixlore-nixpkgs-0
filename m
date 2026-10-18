From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Sun, 18 Oct 2026 19:32:40 +0000
Message-ID: <569770.rc4308422658@nixpkgs.nixlore.dev>
In-Reply-To: <569770.patch.5253ee8797e6@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.patch.5253ee8797e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4308422658
X-GitHub-Login: neobrain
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

Does this have any use/effect? wayland is already used conditionally below, so there shouldn't be any need to add another layer of conditionality here.

It's an existing pattern in other packages, but those all pull in much heavier dependencies than wayland itself AFAICS. Even then, given the size of the opencode closure itself, a support flag doesn't make much sense to save space here.
