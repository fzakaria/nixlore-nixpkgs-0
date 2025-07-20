From: "nextlevelshit" <nextlevelshit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pycharm-professional: BOOT_JDK: unbound variable
Date: Sun, 20 Jul 2025 08:41:00 +0000
Message-ID: <426815.c3094359409@nixpkgs.nixlore.dev>
In-Reply-To: <426815@nixpkgs.nixlore.dev>
References: <426815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426815#issuecomment-3094359409
X-GitHub-Login: nextlevelshit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same happens with Webstorm like already said, but here some additional logs:

```
NIXPKGS_ALLOW_UNFREE=1 nix shell nixpkgs#jetbrains.webstorm --impure
error: builder for '/nix/store/7b3m34yw2l59gq2vb9daqmqsac440vq9-jetbrains-jdk-jcef-21.0.6-b895.109.drv' failed with exit code 1;
       last 25 log lines:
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
       > ++ ldd /bin/ls
       > ++ grep musl
       > ++ head -1
       > ++ cut -d ' ' -f1
       > ldd: /bin/ls: $No such file or directory
       > + libc=
       > + '[' -z ']'
       > + return 1
       > + LINUX_TARGET='      --build=x86_64-unknown-linux-gnu       --openjdk-target=x86_64-unknown-linux-gnu'
       > ./jb/project/tools/linux/scripts/mkimages_x64.sh: line 35: BOOT_JDK: unbound variable
       For full logs, run:
         nix log /nix/store/7b3m34yw2l59gq2vb9daqmqsac440vq9-jetbrains-jdk-jcef-21.0.6-b895.109.drv
error: 1 dependencies of derivation '/nix/store/syqngwgsx78cgrk8mwk5xcsm0wawpdww-webstorm-2025.1.2.drv' failed to build
```
