From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel/modules-closure.sh: depmod fails on Linux 6.12+ due to missing modules.builtin.modinfo
Date: Tue, 27 Jan 2026 09:40:05 +0000
Message-ID: <484106.rc2731117325@nixpkgs.nixlore.dev>
In-Reply-To: <484106.patch.7c7826241031@nixpkgs.nixlore.dev>
References: <484106@nixpkgs.nixlore.dev> <484106.patch.7c7826241031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484106#discussion_r2731117325
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
> @@ -107,9 +107,13 @@ fi
> [...]
> +fi
>  
>  depmod -b $out -a $version
>  
>  # remove original hints from final derivation
>  rm $out/lib/modules/"$version"/modules.order
>  rm $out/lib/modules/"$version"/modules.builtin
> +rm -f $out/lib/modules/"$version"/modules.builtin.modinfo

```suggestion
rm $out/lib/modules/"$version"/modules.builtin.modinfo
```

(for the same reason)
