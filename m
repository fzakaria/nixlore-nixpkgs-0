From: "curoky" <curoky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: fix static build
Date: Sat, 03 Oct 2026 10:11:51 +0000
Message-ID: <569515.rc4172706130@nixpkgs.nixlore.dev>
In-Reply-To: <569515.rc4172568784@nixpkgs.nixlore.dev>
References: <569515@nixpkgs.nixlore.dev> <569515.rc4172568784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569515#discussion_r4172706130
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/radare2/fix-static-sdb-build.patch b/pkgs/development/tools/analysis/radare2/fix-static-sdb-build.patch
> @@ -0,0 +1,125 @@
> [...]
> +
> +-libsdb_install = custom_target('libr2sdb',
> +-  input : libsdb_dynamic,
> +-  output : 'libsdb' + lib_extension,
> +-  command : copyinout,
> +-  install : true,
> +-  install_dir : get_option('libdir'))
> ++if host_machine.system() == 'uefi' or default_library_type != 'static'

It is intentional for the radare2 6.2.0 source packaged here. Its UEFI Meson cross file explicitly sets:

```ini
[host_machine]
system = 'uefi'
```

https://github.com/radareorg/radare2/blob/6.2.0/dist/uefi/cross-uefi.ini#L14-L18

Meson accepts the cross-file `system` value as a string even though `uefi` is not listed among the conventional names in that reference table. This UEFI branch already existed upstream; this patch only preserves its existing behavior when adding the static-library guard.
