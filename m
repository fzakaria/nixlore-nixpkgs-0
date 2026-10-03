From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: fix static build
Date: Sat, 03 Oct 2026 09:37:02 +0000
Message-ID: <569515.rc4172568784@nixpkgs.nixlore.dev>
In-Reply-To: <569515.patch.55a7ccb269a5@nixpkgs.nixlore.dev>
References: <569515@nixpkgs.nixlore.dev> <569515.patch.55a7ccb269a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569515#discussion_r4172568784
X-GitHub-Login: azahi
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

There's no "uefi" in Meson's [reference](https://mesonbuild.com/Reference-tables.html#operating-system-names). Is this a typo?
