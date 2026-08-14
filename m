From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Switch Cygwin over to GCC NG
Date: Fri, 14 Aug 2026 17:21:43 +0000
Message-ID: <552087.c5296200463@nixpkgs.nixlore.dev>
In-Reply-To: <552087@nixpkgs.nixlore.dev>
References: <552087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552087#issuecomment-5296200463
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
gcc>     /nix/store/3kaakrwd1jia637aa3cpj3lkgfxwg3k3-bash-5.3p15/bin/bash ../../gcc-15.3.0/gcc/../mkinstalldirs ${fix_dir}; \
gcc>     chmod a+rx ${fix_dir} || true; \
gcc>     (TARGET_MACHINE='aarch64-unknown-linux-gnu'; srcdir=`cd ../../gcc-15.3.0/gcc; ${PWDCMD-pwd}`; \
gcc>       SHELL='/nix/store/3kaakrwd1jia637aa3cpj3lkgfxwg3k3-bash-5.3p15/bin/bash'; MACRO_LIST=`${PWDCMD-pwd}`/macro_list ; \
gcc>       gcc_dir=`${PWDCMD-pwd}` ; \
gcc>       export TARGET_MACHINE srcdir SHELL MACRO_LIST && \
gcc>       cd ../build-aarch64-unknown-linux-gnu/fixincludes && \
gcc>       /nix/store/3kaakrwd1jia637aa3cpj3lkgfxwg3k3-bash-5.3p15/bin/bash ./fixinc.sh "${gcc_dir}/${fix_dir}" \
gcc>         `echo /usr/include | sed -e :a -e 's,[^/]*/\.\.\/,,' -e ta`  ); \
gcc>   done; \
gcc> fi
gcc> The directory (BUILD_SYSTEM_HEADER_DIR) that should contain system headers does not exist:
gcc>   /usr/include
gcc> make[2]: *** [Makefile:3646: stmp-fixinc] Error 1
gcc> make[2]: *** Waiting for unfinished jobs....
gcc> rm gcc.pod
gcc> make[2]: Leaving directory '/build/build/gcc'
gcc> make[1]: *** [Makefile:4690: all-gcc] Error 2
gcc> make[1]: Leaving directory '/build/build'
gcc> make: *** [Makefile:1040: all] Error 2
```

This seems to be the problem
