From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] minimal-bootstrap: Hook up with stdenv
Date: Mon, 19 Jan 2026 10:19:59 +0000
Message-ID: <479322.rc2704132068@nixpkgs.nixlore.dev>
In-Reply-To: <479322.patch.5500570e9fb6@nixpkgs.nixlore.dev>
References: <479322@nixpkgs.nixlore.dev> <479322.patch.5500570e9fb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479322#discussion_r2704132068
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/stdenv/default.nix b/pkgs/test/stdenv/default.nix
> @@ -456,10 +457,9 @@ in
>      derivation {
>        name = "ensure-no-execve-in-setup-sh";
>        inherit (stdenv.hostPlatform) system;
> -      builder = "${stdenv.bootstrapTools}/bin/bash";
> -      PATH = "${pkgs.strace}/bin:${stdenv.bootstrapTools}/bin";
> -      initialPath = [
> -        stdenv.bootstrapTools
> +      builder = "${initialBash}/bin/bash";

```suggestion
      builder = lib.getExe initialBash;
```
