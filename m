From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel/modules-closure.sh: depmod fails on Linux 6.12+ due to missing modules.builtin.modinfo
Date: Tue, 27 Jan 2026 09:39:55 +0000
Message-ID: <484106.rc2731116725@nixpkgs.nixlore.dev>
In-Reply-To: <484106.patch.7c7826241031@nixpkgs.nixlore.dev>
References: <484106@nixpkgs.nixlore.dev> <484106.patch.7c7826241031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484106#discussion_r2731116725
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
> @@ -107,9 +107,13 @@ fi
>  # copy module ordering hints for depmod
>  cp $kernel/lib/modules/"$version"/modules.order $out/lib/modules/"$version"/.
>  cp $kernel/lib/modules/"$version"/modules.builtin $out/lib/modules/"$version"/.
> +if [ -f $kernel/lib/modules/"$version"/modules.builtin.modinfo ]; then

It looks like modules.builtin.modinfo was added in 5.2.  We don't support older than that, so I think this should always exist when modules.builtin does?
