From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: don't use hardcoded /sbin/resolvconf in udhcpc default.script
Date: Sat, 18 Apr 2026 07:58:09 +0000
Message-ID: <507760.rc3104831250@nixpkgs.nixlore.dev>
In-Reply-To: <507760.patch.7894aae821d6@nixpkgs.nixlore.dev>
References: <507760@nixpkgs.nixlore.dev> <507760.patch.7894aae821d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507760#discussion_r3104831250
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
> @@ -167,6 +167,7 @@ stdenv.mkDerivation rec {
>      1 a busybox() { '$out'/bin/busybox "$@"; }\
>      logger() { '$out'/bin/logger "$@"; }\
>      ' ${debianDispatcherScript} > ${outDispatchPath}
> +    sed -i 's|/sbin/resolvconf|"$(busybox which resolvconf)"|g' ${outDispatchPath}

Why not the following?

```suggestion
    sed -i 's|/sbin/resolvconf|busybox resolvconf|g' ${outDispatchPath}
```
