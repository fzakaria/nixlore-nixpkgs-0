From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] minimal-bootstrap: Hook up with stdenv
Date: Mon, 19 Jan 2026 10:19:10 +0000
Message-ID: <479322.rc2704129155@nixpkgs.nixlore.dev>
In-Reply-To: <479322.patch.5500570e9fb6@nixpkgs.nixlore.dev>
References: <479322@nixpkgs.nixlore.dev> <479322.patch.5500570e9fb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479322#discussion_r2704129155
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -407,7 +351,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
>          # Historically, the wrapper didn't use runtimeShell, so the used shell had to be changed explicitly
>          # (or stdenvNoCC.shell would be used) which happened in stage4.
>          binutils = super.binutils.override {
> -          runtimeShell = "${bootstrapTools}/bin/bash";
> +          runtimeShell = "${stage0.bash}/bin/bash";

```suggestion
          runtimeShell = lib.getExe stage0.bash;
```
