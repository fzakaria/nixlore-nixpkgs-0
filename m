From: "fred21O4" <fred21O4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: don't use hardcoded /sbin/resolvconf in udhcpc default.script
Date: Mon, 20 Apr 2026 00:20:19 +0000
Message-ID: <507760.rc3107748225@nixpkgs.nixlore.dev>
In-Reply-To: <507760.rc3104831250@nixpkgs.nixlore.dev>
References: <507760@nixpkgs.nixlore.dev> <507760.rc3104831250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507760#discussion_r3107748225
X-GitHub-Login: fred21O4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
> @@ -167,6 +167,7 @@ stdenv.mkDerivation rec {
>      1 a busybox() { '$out'/bin/busybox "$@"; }\
>      logger() { '$out'/bin/logger "$@"; }\
>      ' ${debianDispatcherScript} > ${outDispatchPath}
> +    sed -i 's|/sbin/resolvconf|"$(busybox which resolvconf)"|g' ${outDispatchPath}

in the script it does ```if [ -x /sbin/resolvconf ]; then ...``` which checks that the file exists so it needs to be a path to the binary.
