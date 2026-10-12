From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conmon: fix static build
Date: Mon, 12 Oct 2026 05:52:12 +0000
Message-ID: <569510.rc4245023102@nixpkgs.nixlore.dev>
In-Reply-To: <569510.patch.d49a3bd88c73@nixpkgs.nixlore.dev>
References: <569510@nixpkgs.nixlore.dev> <569510.patch.d49a3bd88c73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569510#discussion_r4245023102
X-GitHub-Login: saschagrunert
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

It would be nice to evaluate this condition once and reuse it for the make flag below, so the two can't disagree. For example, add `let withSystemd = lib.meta.availableOn stdenv.hostPlatform systemdMinimal; in` above `stdenv.mkDerivation` (it's outside the diff, so I can't suggest it inline), then:

```suggestion
  ++ lib.optional withSystemd systemdMinimal
```
