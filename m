From: "TienIC" <TienIC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pycharm-professional: BOOT_JDK: unbound variable
Date: Sun, 20 Jul 2025 14:27:38 +0000
Message-ID: <426815.c3094569105@nixpkgs.nixlore.dev>
In-Reply-To: <426815@nixpkgs.nixlore.dev>
References: <426815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426815#issuecomment-3094569105
X-GitHub-Login: TienIC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### Nixpkgs version
> * Unstable (25.11)
> 
> ### Describe the bug
> I cannot intall pycharm or any of the other IDEs from Jetbrains. When I add it to packages it just fails to install with the error:
> 
> ```
> building the system configuration...
> error: builder for '/nix/store/7b3m34yw2l59gq2vb9daqmqsac440vq9-jetbrains-jdk-jcef-21.0.6-b895.109.drv' failed with exit code 1;
>        last 25 log lines:
>        >   --with-hotspot-build-time=2024-09-14
>        >   --with-copyright-year=2024
>        >   --disable-absolute-paths-in-output
>        >   --with-build-user=builduser'
>        > + JCEF_PATH=./jcef_linux_x64
>        > + WITH_DEBUG_LEVEL=--with-debug-level=release
>        > + RELEASE_NAME=linux-x86_64-server-release
>        > + jbr_name_postfix=
>        > + case "$bundle_type" in
>        > + do_reset_changes=1
>        > + jbr_name_postfix=_jcef
>        > + do_maketest=1
>        > + '[' -z '' ']'
>        > + do_configure
>        > + is_musl
>        > ++ grep musl
>        > ++ ldd /bin/ls
>        > ++ cut -d ' ' -f1
>        > ++ head -1
>        > ldd: /bin/ls: $No such file or directory
>        > + libc=
>        > + '[' -z ']'
>        > + return 1
>        > + LINUX_TARGET='      --build=x86_64-unknown-linux-gnu       --openjdk-target=x86_64-unknown-linux-gnu'
>        > ./jb/project/tools/linux/scripts/mkimages_x64.sh: line 35: BOOT_JDK: unbound variable
>        For full logs, run:
>          nix log /nix/store/7b3m34yw2l59gq2vb9daqmqsac440vq9-jetbrains-jdk-jcef-21.0.6-b895.109.drv
> error: 1 dependencies of derivation '/nix/store/f1m55sb0drnkd3ha20a21h9qfki9yaz8-pycharm-professional-2025.1.2.drv' failed to build
> ```
> 
> ### Steps to reproduce
> I just added jetbrains.pycharm-professional to my pakage list in configuration.nix and it fails. If I remove that it builds fine.
> 
> ### Expected behaviour
> It should install.
> 
> ### Screenshots
> _No response_
> 
> ### Relevant log output
> ...
> ++ VENDOR_NAME='JetBrains s.r.o.'
> ++ VENDOR_VERSION_STRING=JBR-21.0.6+7-895.109
> ++ '[' -z jcef ']'
> ++ VENDOR_VERSION_STRING=JBR-21.0.6+7-895.109-jcef
> ++ do_reset_changes=0
> ++ do_reset_dcevm=0
> ++ HEAD_REVISION=0
> ++ STATIC_CONF_ARGS=
> ++ common_conf_props_file=jb/project/tools/common/static_conf_args.txt
> ++ [[ -f jb/project/tools/common/static_conf_args.txt ]]
> ++ STATIC_CONF_ARGS=--with-vendor-vm-bug-url=https://youtrack.jetbrains.com/issues/JBR
> +++ uname -s
> ++ OS_NAME=Linux
> ++ TZ=UTC
> ++ export TZ
> ++ COPYRIGHT_YEAR=
> ++ BUILD_TIME=
> ++ TOUCH_TIME=
> ++ REPRODUCIBLE_TAR_OPTS=
> ++ case "$OS_NAME" in
> +++ date --utc --date=@1726275531 +%Y
> ++ COPYRIGHT_YEAR=2024
> +++ date --utc --date=@1726275531 +%F
> ++ BUILD_TIME=2024-09-14
> ++ REPRODUCIBLE_TAR_OPTS='--mtime=@1726275531 --owner=0 --group=0 --numeric-owner --pax-option=exthdr.name=%d/PaxHeaders/%f,delete=atime,delete=ctime'
> ++ WITH_ZIPPED_NATIVE_DEBUG_SYMBOLS=--with-native-debug-symbols=zipped
> ++ '[' jcef == nomodft ']'
> ++ WITH_BUNDLED_FREETYPE=
> ++ '[' jcef == vk ']'
> ++ WITH_VULKAN=
> ++ REPRODUCIBLE_BUILD_OPTS='--with-source-date=1726275531
>   --with-hotspot-build-time=2024-09-14
>   --with-copyright-year=2024
>   --disable-absolute-paths-in-output
>   --with-build-user=builduser'
> + JCEF_PATH=./jcef_linux_x64
> + WITH_DEBUG_LEVEL=--with-debug-level=release
> + RELEASE_NAME=linux-x86_64-server-release
> + jbr_name_postfix=
> + case "$bundle_type" in
> + do_reset_changes=1
> + jbr_name_postfix=_jcef
> + do_maketest=1
> + '[' -z '' ']'
> + do_configure
> + is_musl
> ++ grep musl
> ++ ldd /bin/ls
> ++ cut -d ' ' -f1
> ++ head -1
> ldd: /bin/ls: $No such file or directory
> + libc=
> + '[' -z ']'
> + return 1
> + LINUX_TARGET='      --build=x86_64-unknown-linux-gnu       --openjdk-target=x86_64-unknown-linux-gnu'
> ./jb/project/tools/linux/scripts/mkimages_x64.sh: line 35: BOOT_JDK: unbound variable
> ### Additional context
> _No response_
> 
> ### System metadata
> * system: `"x86_64-linux"`
> * host os: `Linux 6.15.6, NixOS, 25.11 (Xantusia), 25.11.20250716.6e98748`
> * multi-user?: `yes`
> * sandbox: `yes`
> * version: `nix-env (Nix) 2.28.4`
> * channels(root): `"nixos"`
> * nixpkgs: `/nix/store/3abvz230bn897gbja4y653jx152m9fqw-source`
> 
> ### Notify maintainers
> [@GenericNerdyUsername](https://github.com/GenericNerdyUsername) [@tymscar](https://github.com/tymscar) [@edwtjo](https://github.com/edwtjo) [@leona-ya](https://github.com/leona-ya) [@theCapypara](https://github.com/theCapypara) [@thiagokokada](https://github.com/thiagokokada)
> 
> **Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)
> 
> ### I assert that this issue is relevant for Nixpkgs
> * [x]  I assert that this is a bug and not a support request.[x]  I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).[x]  I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
> 
> ### Is this issue important to you?
> Add a 👍 [reaction](https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/) to [issues you find important](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

I use Rider and have the same error as you. You can use this temporarily.

     # Rider
      dotnet-sdk
      (jetbrains.rider.override {
         jdk = pkgs.openjdk21;
      })
      # Rider
