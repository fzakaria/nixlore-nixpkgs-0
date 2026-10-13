From: "curoky" <curoky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conmon: fix static build
Date: Tue, 13 Oct 2026 16:11:23 +0000
Message-ID: <569510.rc4261101082@nixpkgs.nixlore.dev>
In-Reply-To: <569510.rc4245023102@nixpkgs.nixlore.dev>
References: <569510@nixpkgs.nixlore.dev> <569510.rc4245023102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569510#discussion_r4261101082
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conmon/package.nix b/pkgs/by-name/co/conmon/package.nix
> @@ -37,8 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
>    buildInputs = [
>      glib
>      libseccomp
> -    systemdMinimal
>    ]
> +  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform systemdMinimal) systemdMinimal

Applied in d49a3bd88c73c247cfc1fa3ba1c6f49ec15ebacc. `withSystemd` is defined once above `stdenv.mkDerivation` and reused by both `buildInputs` and `makeFlags`. Local fresh builds and `nix-build --check` passed for native x86_64, x86_64 musl-static, and aarch64 musl-static; the aarch64 binary was not executed on this x86_64 host.

AI disclosure: TraeCode (GPT-5) assisted with the patch and local validation; Trae (GPT-6) assisted with posting this review reply. I reviewed and approved the contribution before submission.
