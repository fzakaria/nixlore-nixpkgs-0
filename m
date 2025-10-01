From: "clementpoiret" <clementpoiret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runapp: init at 0.4.1
Date: Wed, 01 Oct 2025 12:47:35 +0000
Message-ID: <447721.rc2394453800@nixpkgs.nixlore.dev>
In-Reply-To: <447721.rc2394441127@nixpkgs.nixlore.dev>
References: <447721@nixpkgs.nixlore.dev> <447721.rc2394441127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447721#discussion_r2394453800
X-GitHub-Login: clementpoiret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/runapp/package.nix b/pkgs/by-name/ru/runapp/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  nix-update-script,
> +  overrideCC,
> +  pkg-config,
> +  stdenv,
> +  systemd,
> +}:
> +let
> +  stdenv' = overrideCC stdenv gcc15;

Compilation is broken with gcc14 which is currently the default version. gcc14 raises an error when one tries to format a `std::span<const char*>` using `std::format/std::println`. This is a feature introduced in gcc15: https://gcc.gnu.org/gcc-15/changes.html#libstdcxx
