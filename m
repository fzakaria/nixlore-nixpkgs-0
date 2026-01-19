From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naja: add meta.changelog
Date: Mon, 19 Jan 2026 18:14:48 +0000
Message-ID: <481695.rc2705727983@nixpkgs.nixlore.dev>
In-Reply-To: <481695.patch.98a58ba8eb31@nixpkgs.nixlore.dev>
References: <481695@nixpkgs.nixlore.dev> <481695.patch.98a58ba8eb31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481695#discussion_r2705727983
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/naja/package.nix b/pkgs/by-name/na/naja/package.nix
> @@ -110,6 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = {
>      description = "Structural Netlist API (and more) for EDA post synthesis flow development";
>      homepage = "https://github.com/najaeda/naja";
> +    changelog = "https://github.com/najaeda/naja/releases/tag/v${finalAttrs.version}";

This will break if we switch to unstable releases, so the following is better since we can easily change it to `src.rev` when we need.

```suggestion
    changelog = "https://github.com/najaeda/naja/releases/tag/v${finalAttrs.src.tag}";
```
