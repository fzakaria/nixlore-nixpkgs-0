From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-05-08
Date: Tue, 12 May 2026 13:40:22 +0000
Message-ID: <517946.c4431063575@nixpkgs.nixlore.dev>
In-Reply-To: <517946@nixpkgs.nixlore.dev>
References: <517946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517946#issuecomment-4431063575
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * `nodejs-slim` fails on darwin

It looks like something changed on stdenv that's causing this, between 40f60e167b1c05aa5386f725eea0cbcae4f7078c...3da978d4c45e9656f498a1b0e96360a14026a6fd. I don't really have the hardware to bisect this further, so I'm sure what's causing this nor how to fix it.

`nix-diff`
```diff
- /nix/store/dxqzjhpf75shmpd2fv9ly5l57mdcanhl-stdenv-darwin.drv:{out}
+ /nix/store/5f8k8lppakjjv98lmz0bbrbhfi5sa0dd-stdenv-darwin.drv:{out}
• The builders do not match
    - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
    + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
• The set of input derivation names do not match:
    - libcxx-20.1.0+apple-sdk-26.0
    - libiconv-109.100.2
    - libresolv-91
    - libutil-72
    + libcxx-21.1.6+apple-sdk-26.4
    + libiconv-113
    + libresolv-93
    + libutil-73
• The input derivation named `apple-sdk-14.4` differs
  - /nix/store/fk53hxj0c4rqm3km70hladfa3p2ffm7k-apple-sdk-14.4.drv:{out}
  + /nix/store/alhxs3gd9xam42m0llyzxz65l2v891g2-apple-sdk-14.4.drv:{out}
  • The builders do not match
      - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
      + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
  • The set of input derivation names do not match:
      - libiconv-109.100.2
      - libresolv-91
      - libutil-72
      + libiconv-113
      + libresolv-93
      + libutil-73
  • The input derivation named `CoreSymbolication-0-unstable-2018-06-17` differs
    - /nix/store/r77hwr1i10vjdmvzqka7qqkb0rxfyi0c-CoreSymbolication-0-unstable-2018-06-17.drv:{out}
    + /nix/store/227ff3g9413mrap2axawksk1f7blaqwi-CoreSymbolication-0-unstable-2018-06-17.drv:{out}
    • The builders do not match
        - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
        + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
    • The input derivation named `bash-5.3p9` differs
      - /nix/store/052d0ym0sfxyddpy8m215mxhpdwl97ik-bash-5.3p9.drv:{out}
      + /nix/store/7n99wr0hbxipp505n54jmpj8p6jrs364-bash-5.3p9.drv:{out}
      • The input derivation named `bootstrap-stage2-stdenv-darwin` differs
        - /nix/store/sfgsjmszi5gib46jafqm8n3inr1sx143-bootstrap-stage2-stdenv-darwin.drv:{out}
        + /nix/store/pvmgx877m36b1f4hjck6jly98y6a8lsr-bootstrap-stage2-stdenv-darwin.drv:{out}
        • The input derivation named `apple-sdk-14.4` differs
          - /nix/store/i7r1qj33fnf11fr6p6gh2gyd0bahb3cg-apple-sdk-14.4.drv:{out}
          + /nix/store/382q2z36a29rxqg0dq1bikgpibckd0xy-apple-sdk-14.4.drv:{out}
          • The input derivation named `macOS-SDK-14.4` differs
            - /nix/store/z7s33zl3lk0wvgvqnn0kh7z7i39348cg-macOS-SDK-14.4.drv:{out}
            + /nix/store/q371b9nkwjbknv1pa9g084jnrcyd8ch6-macOS-SDK-14.4.drv:{out}
            • The input derivation named `pbzx-1.0.2` differs
              - /nix/store/ijssrawbqa6j3bklh9934kmsxf6m3yhf-pbzx-1.0.2.drv:{out}
              + /nix/store/qy42znw8ssmk8p0qmlbxgxkram8qq1xn-pbzx-1.0.2.drv:{out}
              • The input derivation named `xar-minimal-501` differs
                - /nix/store/wxd7a4dj12lhjkjpqb6k7xjjmd4nl39m-xar-minimal-501.drv:{dev}
                + /nix/store/hn3arkd4j3nwb59hhk588i8qrqbvmm28-xar-minimal-501.drv:{dev}
                • The input derivation named `libxml2-2.15.2` differs
                  - /nix/store/ryp8ajpm9yd3sc5cwvfqr55b38iwzjv6-libxml2-2.15.2.drv:{dev}
                  + /nix/store/wz10j8p531ivc7hjm2sn6p3247zmcv6k-libxml2-2.15.2.drv:{dev}
                  • The set of input derivation names do not match:
                      - libiconv-109.100.2
                      + libiconv-113
                  • The environments do not match:
                      propagatedBuildInputs=''
                      /nix/store/9sw4lh7sf01yhl91a0wdlgcrx3glihkp-find-xml-catalogs-hook ←/nix/store/74q2shinkmw8brhjpyzlhz3kjbkb5lk8-libiconv-109.100.2-dev←→/nix/store/kcf8g8m43gdjxrk5l8fb0dpassrkmq0g-libiconv-113-dev→
                  ''
                • Skipping environment comparison
              • Skipping environment comparison
            • Skipping environment comparison
          • Skipping environment comparison
        • The input derivation named `clang-wrapper-21.1.8` differs
          - /nix/store/mi63kq7lh5y62q7zsk6rjc6asi1hi8s6-clang-wrapper-21.1.8.drv:{out}
          + /nix/store/yrhg8lk0n422rpj84p3and6v5s84brkf-clang-wrapper-21.1.8.drv:{out}
          • The set of input derivation names do not match:
              - libcxx-20.1.0+apple-sdk-26.0
              + libcxx-21.1.6+apple-sdk-26.4
          • The input derivation named `apple-sdk-14.4` differs
            - /nix/store/bpmvbc9nsgri359ckrd927n4ll0ak1cv-apple-sdk-14.4.drv:{out}
            + /nix/store/2w11fy96y42cw66plk65l6zr8lxipxg7-apple-sdk-14.4.drv:{out}
            • The set of input derivation names do not match:
                - libiconv-109.100.2
                - libresolv-91
                - libutil-72
                + libiconv-113
                + libresolv-93
                + libutil-73
            • The input derivation named `cups-headers-2.4.16` differs
              - /nix/store/3c9rihzv4a86ficfqp5sfbbkwlxr8h93-cups-headers-2.4.16.drv:{out}
              + /nix/store/vm1r2i5356l0lq0z5rsc7hlj3k7z69vm-cups-headers-2.4.16.drv:{out}
              • The set of input derivation names do not match:
                  - libresolv-91
                  + libresolv-93
              • The environments do not match:
                  __json=''
                  ←{"__darwinAllowLocalNetworking":false,"__impureHostDeps":["/bin/sh","/usr/lib/libSystem.B.dylib","/usr/lib/system/libunc.dylib","/dev/zero","/dev/random","/dev/urandom","/bin/sh"],"__propagatedImpureHostDeps":[],"__propagatedSandboxProfile":[""],"__sandboxProfile":"","buildInputs":["/nix/store/vcwlxdf3g2q8bww1ix093n0brk70rqa1-libresolv-91-dev"],"builder":"/nix/store/0d63j9ma2simwi7ahsibd3a7vpca99ws-bootstrap-tools/bin/bash","cmakeFlags":[],"configureFlags":["ac_cv_path_AR=ar"],"depsBuildBuild":[],"depsBuildBuildPropagated":[],"depsBuildTarget":[],"depsBuildTargetPropagated":[],"depsHostHost":[],"depsHostHostPropagated":[],"depsTargetTarget":[],"depsTargetTargetPropagated":[],"doCheck":false,"doInstallCheck":false,"dontBuild":true,"env":{},"installTargets":["install-headers"],"mesonFlags":[],"name":"cups-headers-2.4.16","nativeBuildInputs":[],"outputChecks":{"out":{}},"outputs":["out"],"patches":[],"pname":"cups-headers","propagatedBuildInputs":[],"propagatedNativeBuildInputs":[],"src":"/nix/store/r50fk7n599pbac88ypv5ff2ig9kbywyg-cups-2.4.16-source.tar.gz","stdenv":"/nix/store/0a81sp9nz5dsiwc4mkjl1y9mpyb6dp9v-bootstrap-stage1-stdenv-darwin","strictDeps":true,"system":"aarch64-darwin","version":"2.4.16"}←→{"__darwinAllowLocalNetworking":false,"__impureHostDeps":["/bin/sh","/usr/lib/libSystem.B.dylib","/usr/lib/system/libunc.dylib","/dev/zero","/dev/random","/dev/urandom","/bin/sh"],"__propagatedImpureHostDeps":[],"__propagatedSandboxProfile":[""],"__sandboxProfile":"","buildInputs":["/nix/store/dnqfj5zbkigziqjczf70kvid7cgi84ym-libresolv-93-dev"],"builder":"/nix/store/0d63j9ma2simwi7ahsibd3a7vpca99ws-bootstrap-tools/bin/bash","cmakeFlags":[],"configureFlags":["ac_cv_path_AR=ar"],"depsBuildBuild":[],"depsBuildBuildPropagated":[],"depsBuildTarget":[],"depsBuildTargetPropagated":[],"depsHostHost":[],"depsHostHostPropagated":[],"depsTargetTarget":[],"depsTargetTargetPropagated":[],"doCheck":false,"doInstallCheck":false,"dontBuild":true,"env":{},"installTargets":["install-headers"],"mesonFlags":[],"name":"cups-headers-2.4.16","nativeBuildInputs":[],"outputChecks":{"out":{}},"outputs":["out"],"patches":[],"pname":"cups-headers","propagatedBuildInputs":[],"propagatedNativeBuildInputs":[],"src":"/nix/store/r50fk7n599pbac88ypv5ff2ig9kbywyg-cups-2.4.16-source.tar.gz","stdenv":"/nix/store/0a81sp9nz5dsiwc4mkjl1y9mpyb6dp9v-bootstrap-stage1-stdenv-darwin","strictDeps":true,"system":"aarch64-darwin","version":"2.4.16"}→
              ''
            • The input derivation named `libsbuf-14.1.0` differs
              - /nix/store/jmmnzmqhnqvvajsm1ixwi6v0llk1xwzw-libsbuf-14.1.0.drv:{dev}
              + /nix/store/va0b9i0f2jphrymr395zqd7x96lq72n2-libsbuf-14.1.0.drv:{dev}
              • The input derivation named `meson-1.10.2` differs
                - /nix/store/fa8cgydpr45mcfjgfn6h7ny37mrsbqh6-meson-1.10.2.drv:{out}
                + /nix/store/ma8g7m43g9j48p4ymh696svbinn4pcv5-meson-1.10.2.drv:{out}
                • The input derivation named `ensure-newer-sources-hook` differs
                  - /nix/store/wlzv8m9mk70cbr8f1px0j1fdfi0jfmiy-ensure-newer-sources-hook.drv:{out}
                  + /nix/store/rsyawkanvvxxmqydxzkk70xbdyi2f0pj-ensure-newer-sources-hook.drv:{out}
                  • The input derivation named `ensure-newer-sources-hook.sh` differs
                    - /nix/store/pxwn55s5dnncpxav9gn0qygyyys4z7l2-ensure-newer-sources-hook.sh.drv:{out}
                    + /nix/store/gmw40blifgf52cmdfc76b3czn33060mw-ensure-newer-sources-hook.sh.drv:{out}
                    • The environments do not match:
                        - enableParallelBuilding=1
                        - enableParallelChecking=1
                        - enableParallelInstalling=1
                        + destination=
                        buildCommand=''
                        ←target=$out''←→target=$out$destination→
                        mkdir -p "$(dirname "$target")"
                        
                        if [ -e "$textPath" ]; then
                          mv "$textPath" "$target"
                        else
                          echo -n "$text" > "$target"
                        fi
                        
                        if [ -n "$executable" ]; then
                          chmod +x "$target"
                        fi
                        
                        eval "$checkPhase"
                    ''
                        passAsFile=←buildCommand←← ←text
                  • Skipping environment comparison
                • The input derivation named `pypa-install-hook` differs
                  - /nix/store/y01jb3k85hymbn40j6wzzps62mi7dm9k-pypa-install-hook.drv:{out}
                  + /nix/store/i7ca6krc2sa0jkfg6fgnqk2k908rddkc-pypa-install-hook.drv:{out}
                  • The input derivation named `python3-3.13.13` differs
                    - /nix/store/vi0rbk2gijaq3dbpjn4l7x3adnvipf0k-python3-3.13.13.drv:{out}
                    + /nix/store/48vxcxjy0m0y0akv7adj2l3v4j4phwji-python3-3.13.13.drv:{out}
                    • The set of input derivation names do not match:
                        - expat-2.7.5
                        + expat-2.8.0
                    • The environments do not match:
                        __json=''
                        {"CPPFLAGS":"-I/nix/store/1g8fkvz2yj6nbfmn3y0wrs82z9g8f0cq-bzip2-1.0.8-dev/include -I/nix/store/vs4jkzhp9v7kk7zw28cr1pp67x29vkgn-libffi-40-dev/include -I/nix/store/vwldknnib6vh31vpxd10y20fnbs3v7p0-ncurses-6.6-dev/include -I/nix/store/6vqlbranmri53hs7cy9xx4l1j8xhx9mj-xz-5.8.3-dev/include -I/nix/store/54dnfq5dsngp7b4dwd407cgpmgkkb623-zlib-1.3.2-dev/include -I/nix/store/p57izy09s07j8a4armmgip8a5mhw1ipg-openssl-3.6.2-dev/include -I/nix/store/3hmaw3874hyp7n4yn4kwwk1c5an5smhy-sqlite-3.51.2-dev/include -I/nix/store/gsna29ywnib7pip4kzn26n55lsfw8a7c-mpdecimal-4.0.1-dev/include ←-I/nix/store/zfd31lhn61003pbk2wirzdq0h4i44f3j-expat-2.7.5-dev/include←→-I/nix/store/crvf4k18bgbc1g1hv1y4bzd2cbi22l18-expat-2.8.0-dev/include→ -I/nix/store/7nvbj6l6y05dyv9yljci6dvid41zvpfg-tzdata-2026b-dev/include -I/nix/store/cn9dmrb1gkzxa5cs5diva93qywlb59dz-gdbm-1.26-dev/include -I/nix/store/mphdwks8dhmzv19hmn254fhr9rqxagyx-readline-8.3p3-dev/include","LDFLAGS":"-L/nix/store/rahx9glv7rqp53cdwrn0gwmap9kn1lih-bzip2-1.0.8/lib -L/nix/store/myr89497xngra0rjz1hl2pq9if4qcql7-libffi-40/lib -L/nix/store/7xx3z3k3y1fhbn4912xahachsj9alvvk-ncurses-6.6/lib -L/nix/store/pz11is8kscz8cv1vx1nkcvhn0di0xbsl-xz-5.8.3/lib -L/nix/store/as5y01s2fsxj42qim7qzzhhyfjkcqvsc-zlib-1.3.2/lib -L/nix/store/18hx50hp43sazr2i3f258vclh67l12z6-openssl-3.6.2/lib -L/nix/store/w6fcjlm41k6qa421h3dvn8fv6xc2vnxi-sqlite-3.51.2/lib -L/nix/store/sl63v3izp53dmr4y4z1hjq0ls40a2vp5-mpdecimal-4.0.1/lib ←-L/nix/store/fagfkzx3yzksfxpgi7bw9hzhn3axlca2-expat-2.7.5/lib←→-L/nix/store/xfqkwkcr5pwhdsz4j6ahwrnm3cilx3lm-expat-2.8.0/lib→ -L/nix/store/1qkq3nji4zgvbj9xl8bybvq56wc10m7j-tzdata-2026b/lib -L/nix/store/fi4pvi6gdhlsb8fnsfsi41z1i15bnb63-gdbm-1.26-lib/lib ←-L/nix/store/vlh9v23srvfnmj002pmn9h0kxl4bnydb-readline-8.3p3/lib","LIBS":"","NIX_LDFLAGS":"","NIX_MAIN_PROGRAM":"python3.13","PYTHONHASHSEED":0,"__darwinAllowLocalNetworking":false,"__impureHostDeps":["/bin/sh","/usr/lib/libSystem.B.dylib","/usr/lib/system/libunc.dylib","/dev/zero","/dev/random","/dev/urandom","/bin/sh"],"__propagatedImpureHostDeps":[],"__propagatedSandboxProfile":[""],"__sandboxProfile":"","buildInputs":["/nix/store/1a4pds70ssvby4n9my8xngjipl40izzs-bash-5.3p9-dev","/nix/store/1g8fkvz2yj6nbfmn3y0wrs82z9g8f0cq-bzip2-1.0.8-dev","/nix/store/vs4jkzhp9v7kk7zw28cr1pp67x29vkgn-libffi-40-dev","/nix/store/vwldknnib6vh31vpxd10y20fnbs3v7p0-ncurses-6.6-dev","/nix/store/6vqlbranmri53hs7cy9xx4l1j8xhx9mj-xz-5.8.3-dev","/nix/store/54dnfq5dsngp7b4dwd407cgpmgkkb623-zlib-1.3.2-dev","/nix/store/p57izy09s07j8a4armmgip8a5mhw1ipg-openssl-3.6.2-dev","/nix/store/3hmaw3874hyp7n4yn4kwwk1c5an5smhy-sqlite-3.51.2-dev","/nix/store/gsna29ywnib7pip4kzn26n55lsfw8a7c-mpdecimal-4.0.1-dev","/nix/store/zfd31lhn61003pbk2wirzdq0h4i44f3j-expat-2.7.5-dev","/nix/store/7nvbj6l6y05dyv9yljci6dvid41zvpfg-tzdata-2026b-dev","/nix/store/cn9dmrb1gkzxa5cs5diva93qywlb59dz-gdbm-1.26-dev","/nix/store/mphdwks8dhmzv19hmn254fhr9rqxagyx-readline-8.3p3-dev"],"builder":"/nix/store/0d63j9ma2simwi7ahsibd3a7vpca99ws-bootstrap-tools/bin/bash","cmakeFlags":[],"configureFlags":["--without-ensurepip","--with-system-expat","--with-system-libmpdec","--with-openssl=/nix/store/p57izy09s07j8a4armmgip8a5mhw1ipg-openssl-3.6.2-dev","--with-tzpath=/nix/store/1qkq3nji4zgvbj9xl8bybvq56wc10m7j-tzdata-2026b/share/zoneinfo","--enable-shared","--enable-gil","--enable-loadable-sqlite-extensions"],"depsBuildBuild":[],"depsBuildBuildPropagated":[],"depsBuildTarget":[],"depsBuildTargetPropagated":[],"depsHostHost":[],"depsHostHostPropagated":[],"depsTargetTarget":[],"depsTargetTargetPropagated":[],"doCheck":false,"doInstallCheck":false,"enableParallelBuilding":true,"enableParallelChecking":true,"enableParallelInstalling":true,"env":{"CPPFLAGS":"-I/nix/store/1g8fkvz2yj6nbfmn3y0wrs82z9g8f0cq-bzip2-1.0.8-dev/include←→-L/nix/store/vlh9v23srvfnmj002pmn9h0kxl4bnydb-readline-8.3p3/lib","LIBS":"","NIX_LDFLAGS":"","NIX_MAIN_PROGRAM":"python3.13","PYTHONHASHSEED":0,"__darwinAllowLocalNetworking":false,"__impureHostDeps":["/bin/sh","/usr/lib/libSystem.B.dylib","/usr/lib/system/libunc.dylib","/dev/zero","/dev/random","/dev/urandom","/bin/sh"],"__propagatedImpureHostDeps":[],"__propagatedSandboxProfile":[""],"__sandboxProfile":"","buildInputs":["/nix/store/1a4pds70ssvby4n9my8xngjipl40izzs-bash-5.3p9-dev","/nix/store/1g8fkvz2yj6nbfmn3y0wrs82z9g8f0cq-bzip2-1.0.8-dev","/nix/store/vs4jkzhp9v7kk7zw28cr1pp67x29vkgn-libffi-40-dev","/nix/store/vwldknnib6vh31vpxd10y20fnbs3v7p0-ncurses-6.6-dev","/nix/store/6vqlbranmri53hs7cy9xx4l1j8xhx9mj-xz-5.8.3-dev","/nix/store/54dnfq5dsngp7b4dwd407cgpmgkkb623-zlib-1.3.2-dev","/nix/store/p57izy09s07j8a4armmgip8a5mhw1ipg-openssl-3.6.2-dev","/nix/store/3hmaw3874hyp7n4yn4kwwk1c5an5smhy-sqlite-3.51.2-dev","/nix/store/gsna29ywnib7pip4kzn26n55lsfw8a7c-mpdecimal-4.0.1-dev","/nix/store/crvf4k18bgbc1g1hv1y4bzd2cbi22l18-expat-2.8.0-dev","/nix/store/7nvbj6l6y05dyv9yljci6dvid41zvpfg-tzdata-2026b-dev","/nix/store/cn9dmrb1gkzxa5cs5diva93qywlb59dz-gdbm-1.26-dev","/nix/store/mphdwks8dhmzv19hmn254fhr9rqxagyx-readline-8.3p3-dev"],"builder":"/nix/store/0d63j9ma2simwi7ahsibd3a7vpca99ws-bootstrap-tools/bin/bash","cmakeFlags":[],"configureFlags":["--without-ensurepip","--with-system-expat","--with-system-libmpdec","--with-openssl=/nix/store/p57izy09s07j8a4armmgip8a5mhw1ipg-openssl-3.6.2-dev","--with-tzpath=/nix/store/1qkq3nji4zgvbj9xl8bybvq56wc10m7j-tzdata-2026b/share/zoneinfo","--enable-shared","--enable-gil","--enable-loadable-sqlite-extensions"],"depsBuildBuild":[],"depsBuildBuildPropagated":[],"depsBuildTarget":[],"depsBuildTargetPropagated":[],"depsHostHost":[],"depsHostHostPropagated":[],"depsTargetTarget":[],"depsTargetTargetPropagated":[],"doCheck":false,"doInstallCheck":false,"enableParallelBuilding":true,"enableParallelChecking":true,"enableParallelInstalling":true,"env":{"CPPFLAGS":"-I/nix/store/1g8fkvz2yj6nbfmn3y0wrs82z9g8f0cq-bzip2-1.0.8-dev/include→ -I/nix/store/vs4jkzhp9v7kk7zw28cr1pp67x29vkgn-libffi-40-dev/include -I/nix/store/vwldknnib6vh31vpxd10y20fnbs3v7p0-ncurses-6.6-dev/include -I/nix/store/6vqlbranmri53hs7cy9xx4l1j8xhx9mj-xz-5.8.3-dev/include -I/nix/store/54dnfq5dsngp7b4dwd407cgpmgkkb623-zlib-1.3.2-dev/include -I/nix/store/p57izy09s07j8a4armmgip8a5mhw1ipg-openssl-3.6.2-dev/include -I/nix/store/3hmaw3874hyp7n4yn4kwwk1c5an5smhy-sqlite-3.51.2-dev/include -I/nix/store/gsna29ywnib7pip4kzn26n55lsfw8a7c-mpdecimal-4.0.1-dev/include ←-I/nix/store/zfd31lhn61003pbk2wirzdq0h4i44f3j-expat-2.7.5-dev/include←→-I/nix/store/crvf4k18bgbc1g1hv1y4bzd2cbi22l18-expat-2.8.0-dev/include→ -I/nix/store/7nvbj6l6y05dyv9yljci6dvid41zvpfg-tzdata-2026b-dev/include -I/nix/store/cn9dmrb1gkzxa5cs5diva93qywlb59dz-gdbm-1.26-dev/include -I/nix/store/mphdwks8dhmzv19hmn254fhr9rqxagyx-readline-8.3p3-dev/include","LDFLAGS":"-L/nix/store/rahx9glv7rqp53cdwrn0gwmap9kn1lih-bzip2-1.0.8/lib -L/nix/store/myr89497xngra0rjz1hl2pq9if4qcql7-libffi-40/lib -L/nix/store/7xx3z3k3y1fhbn4912xahachsj9alvvk-ncurses-6.6/lib -L/nix/store/pz11is8kscz8cv1vx1nkcvhn0di0xbsl-xz-5.8.3/lib -L/nix/store/as5y01s2fsxj42qim7qzzhhyfjkcqvsc-zlib-1.3.2/lib -L/nix/store/18hx50hp43sazr2i3f258vclh67l12z6-openssl-3.6.2/lib -L/nix/store/w6fcjlm41k6qa421h3dvn8fv6xc2vnxi-sqlite-3.51.2/lib -L/nix/store/sl63v3izp53dmr4y4z1hjq0ls40a2vp5-mpdecimal-4.0.1/lib ←-L/nix/store/fagfkzx3yzksfxpgi7bw9hzhn3axlca2-expat-2.7.5/lib←→-L/nix/store/xfqkwkcr5pwhdsz4j6ahwrnm3cilx3lm-expat-2.8.0/lib→ -L/nix/store/1qkq3nji4zgvbj9xl8bybvq56wc10m7j-tzdata-2026b/lib -L/nix/store/fi4pvi6gdhlsb8fnsfsi41z1i15bnb63-gdbm-1.26-lib/lib -L/nix/store/vlh9v23srvfnmj002pmn9h0kxl4bnydb-readline-8.3p3/lib","LIBS":"","NIX_LDFLAGS":"","NIX_MAIN_PROGRAM":"python3.13","PYTHONHASHSEED":0},"mesonFlags":[],"name":"python3-3.13.13","nativeBuildInputs":["/nix/store/lhfj54gq0szqykyc1g4lc5n4dkvfxssp-nuke-refs"],"outputChecks":{"out":{"disallowedReferences":["/nix/store/p57izy09s07j8a4armmgip8a5mhw1ipg-openssl-3.6.2-dev"]}},"outputs":["out"],"patches":["/nix/store/s5myj3ybdn7wrsfpydj48mm24vnvw6bc-no-ldconfig.patch","/nix/store/73bwxvdmw63kgb1x27nqr7hh227nz04g-virtualenv-permissions.patch","/nix/store/lpfs02z2i2hamz9f50p4bz6v0fs0600j-mimetypes.patch"],"pname":"python3","postFixup":"","postInstall":"# needed for some packages, especially packages that backport functionality\n# to 2.x from 3.x\nfor item in $out/lib/python3.13/test/*; do\n  if [[ \"$item\" != */test_support.py*\n     && \"$item\" != */test/support\n     && \"$item\" != */test/libregrtest\n     && \"$item\" != */test/regrtest.py* ]]; then\n    rm -rf \"$item\"\n  else\n    echo $item\n  fi\ndone\ntouch $out/lib/python3.13/test/__init__.py\n\n# Determinism: Windows installers were not deterministic.\n# We're also not interested in building Windows installers.\nfind \"$out\" -name 'wininst*.exe' | xargs -r rm -f\n\n# Use Python3 as default python\nln -s \"$out/bin/idle3\" \"$out/bin/idle\"\nln -s \"$out/bin/pydoc3\" \"$out/bin/pydoc\"\nln -s \"$out/bin/python3\" \"$out/bin/python\"\nln -s \"$out/bin/python3-config\" \"$out/bin/python-config\"\nln -s \"$out/lib/pkgconfig/python3.pc\" \"$out/lib/pkgconfig/python.pc\"\nln -sL \"$out/share/man/man1/python3.1.gz\" \"$out/share/man/man1/python.1.gz\"\n\n# Get rid of retained dependencies on -dev packages, and remove\n# some $TMPDIR references to improve binary reproducibility.\n# Note that the .pyc file of _sysconfigdata.py should be regenerated!\nfor i in $out/lib/python3.13/_sysconfigdata*.py $out/lib/python3.13/config-3.13*/Makefile; do\n   sed -i $i -e \"s|$TMPDIR|/no-such-path|g\"\ndone\n\n# Further get rid of references. https://github.com/NixOS/nixpkgs/issues/51668\nfind $out/lib/python*/config-* -type f -print -exec nuke-refs -e /1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9 -e /nix/store/1qkq3nji4zgvbj9xl8bybvq56wc10m7j-tzdata-2026b '{}' +\nfind $out/lib -name '_sysconfigdata*.py*' -print -exec nuke-refs -e /1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9 -e /nix/store/1qkq3nji4zgvbj9xl8bybvq56wc10m7j-tzdata-2026b '{}' +\n\n# Make the sysconfigdata module accessible on PYTHONPATH\n# This allows build Python to import host Python's sysconfigdata\nmkdir -p \"$out/lib/python3.13/site-packages\"\nln -s \"$out/lib/python3.13/\"_sysconfigdata*.py \"$out/lib/python3.13/site-packages/\"\n# Include a sitecustomize.py file\ncp /nix/store/gx4pa1m75g8rrrggj7gi3bg38m4lg3q5-sitecustomize.py $out/lib/python3.13/site-packages/sitecustomize.py\n# Determinism: deterministic bytecode\n# First we delete all old bytecode.\nfind $out -type d -name __pycache__ -print0 | xargs -0 -I {} rm -rf \"{}\"\n# Python 3.7 implements PEP 552, introducing support for deterministic bytecode.\n# compileall uses the therein introduced checked-hash method by default when\n# `SOURCE_DATE_EPOCH` is set.\n# We exclude lib2to3 because that's Python 2 code which fails\n# We build 3 levels of optimized bytecode. Note the default level, without optimizations,\n# is not reproducible yet. https://bugs.python.org/issue29708\n# Not creating bytecode will result in a large performance loss however, so we do build it.\nfind $out -name \"*.py\" | $out/bin/python -m compileall -q -f -x \"lib2to3\" -i -\nfind $out -name \"*.py\" | $out/bin/python -O  -m compileall -q -f -x \"lib2to3\" -i -\nfind $out -name \"*.py\" | $out/bin/python -OO -m compileall -q -f -x \"lib2to3\" -i -\n# *strip* shebang from libpython gdb script - it should be dual-syntax and\n# interpretable by whatever python the gdb in question is using, which may\n# not even match the major version of this python. doing this after the\n# bytecode compilations for the same reason - we don't want bytecode generated.\nmkdir -p $out/share/gdb\nsed '/^#!/d' Tools/gdb/libpython.py > $out/share/gdb/libpython.py\n\n# Disable system-wide pip installation. See https://peps.python.org/pep-0668/.\ncat <<'EXTERNALLY_MANAGED' > $out/lib/python3.13/EXTERNALLY-MANAGED\n[externally-managed]\nError=This command has been disabled as it tries to modify the immutable\n `/nix/store` filesystem.\n\n To use Python with Nix and nixpkgs, have a look at the online documentation:\n <https://nixos.org/manual/nixpkgs/stable/#python>.\nEXTERNALLY_MANAGED\n","postPatch":"substituteInPlace Lib/subprocess.py \\\n  --replace-fail \"'/bin/sh'\" \"'/nix/store/av594mpvy5hpcgyhbld2ljidp6qjq3ih-bash-5.3p9/bin/sh'\"\nsubstituteInPlace Lib/mimetypes.py \\\n  --replace-fail \"@mime-types@\" \"/nix/store/m8pvd9q9ha6w93q1vkcsdjns81535c34-mailcap-2.1.54\"\n","preConfigure":"# Attempt to purify some of the host info collection\nsed -E -i -e 's/uname -r/echo/g' -e 's/uname -n/echo nixpkgs/g' config.guess\nsed -E -i -e 's/uname -r/echo/g' -e 's/uname -n/echo nixpkgs/g' configure\n# Override the auto-detection in setup.py, which assumes a universal build\nexport PYTHON_DECIMAL_WITH_MACHINE=uint128\n# Ensure that modern platform features are enabled on Darwin in spite of having no version suffix.\nsed -E -i -e 's|Darwin/\\[12\\]\\[0-9\\]\\.\\*|Darwin/*|' configure\n# Also override the auto-detection in `configure`.\nsubstituteInPlace configure \\\n  --replace-fail 'libmpdec_machine=universal' 'libmpdec_machine=uint128'\nexport CFLAGS_NODIST=\"-fno-semantic-interposition\"\n","preFixup":"","prePatch":"substituteInPlace configure --replace-fail '`/usr/bin/arch`' '\"i386\"'\n","propagatedBuildInputs":[],"propagatedNativeBuildInputs":[],"separateDebugInfo":true,"setupHook":"/nix/store/ng11ajsgxfr85dsxckcyrn7fpb5a1bfc-python-setup-hook.sh","src":"/nix/store/d56bcbhz02g29c3lh770db2y0g7f5zg0-Python-3.13.13.tar.xz","stdenv":"/nix/store/0a81sp9nz5dsiwc4mkjl1y9mpyb6dp9v-bootstrap-stage1-stdenv-darwin","strictDeps":false,"system":"aarch64-darwin","version":"3.13.13"}
                    ''
                  • The input derivation named `python3.13-installer-1.0.0` differs
                    - /nix/store/sg71rdqfhblby98safzhf22hxqwpga41-python3.13-installer-1.0.0.drv:{out}
                    + /nix/store/6p41xn8nfw7f5m8ip0dy7ygx8dc66glm-python3.13-installer-1.0.0.drv:{out}
                    • The input derivation named `pypa-build-hook.sh` differs
                      - /nix/store/cnjpqncs5jpiv75bib9dpqkx8pfq2vra-pypa-build-hook.sh.drv:{out}
                      + /nix/store/9m59iqnb39hpildpbsk9yixbgzwrzd31-pypa-build-hook.sh.drv:{out}
                      • The input derivation named `python3.13-bootstrap-build-1.4.4` differs
                        - /nix/store/yb6bmp55cm7wgz5f7mkb35nwcn4wa389-python3.13-bootstrap-build-1.4.4.drv:{out}
                        + /nix/store/lkngicb7pyv66khrx8321l63n300f7dz-python3.13-bootstrap-build-1.4.4.drv:{out}
                        • The set of input derivation names do not match:
                            - python3.13-bootstrap-packaging-25.0
                            + python3.13-bootstrap-packaging-26.1
                        • The input derivation named `python3.13-bootstrap-flit-core-3.12.0` differs
                          - /nix/store/sxna879pl7gd27524hx8dzy3mk1jm5jn-python3.13-bootstrap-flit-core-3.12.0.drv:{out}
                          + /nix/store/mjca5adpdk033s62rjdlpv89ml2vzjai-python3.13-bootstrap-flit-core-3.12.0.drv:{out}
                          • Input derivations differ but have already been compared
                              python3-3.13.13
                          • Skipping environment comparison
                        • The input derivation named `python3.13-bootstrap-installer-1.0.0` differs
                          - /nix/store/7fwf3m0y35m1rycqzzcipcy36gmr6klw-python3.13-bootstrap-installer-1.0.0.drv:{out}
                          + /nix/store/6s4k83kh8rj0x7dn1jz7idnmbhxnfiaw-python3.13-bootstrap-installer-1.0.0.drv:{out}
                          • Input derivations differ but have already been compared
                              python3-3.13.13
                              python3.13-bootstrap-flit-core-3.12.0
                          • Skipping environment comparison
                        • The input derivation named `python3.13-bootstrap-pyproject-hooks-1.2.0` differs
                          - /nix/store/v8fycz070fmhbsifaq9jgybrsxcn66g3-python3.13-bootstrap-pyproject-hooks-1.2.0.drv:{out}
                          + /nix/store/k0av3gqxhvnxw45cmin7w2x2x97gridr-python3.13-bootstrap-pyproject-hooks-1.2.0.drv:{out}
                          • Input derivations differ but have already been compared
                              python3-3.13.13
                              python3.13-bootstrap-flit-core-3.12.0
                              python3.13-bootstrap-installer-1.0.0
                          • Skipping environment comparison
                        • The input derivation named `python3.13-bootstrap-tomli-2.4.0` differs
                          - /nix/store/jwj7ac1irmrkjgnpv8qz7yp3vlx438ap-python3.13-bootstrap-tomli-2.4.0.drv:{out}
                          + /nix/store/n37i1l15114gmfha43xavyfj2wn8vqd3-python3.13-bootstrap-tomli-2.4.0.drv:{out}
                          • Input derivations differ but have already been compared
                              python3-3.13.13
                              python3.13-bootstrap-flit-core-3.12.0
                              python3.13-bootstrap-installer-1.0.0
                          • Skipping environment comparison
                        • Input derivations differ but have already been compared
                            python3-3.13.13
                        • Skipping environment comparison
                      • Skipping environment comparison
                    • The input derivation named `pypa-install-hook` differs
                      - /nix/store/3rd7cjc09szsr1rw92cx4q9y49cw3yxj-pypa-install-hook.drv:{out}
                      + /nix/store/0k8c4734i98ksvb5x6hq2rgsk8pg6mr9-pypa-install-hook.drv:{out}
                      • Input derivations differ but have already been compared
                          python3-3.13.13
                          python3.13-bootstrap-installer-1.0.0
                      • Skipping environment comparison
                    • The input derivation named `python-imports-check-hook.sh` differs
                      - /nix/store/z4hyg9yaixfc07qy7ra4gcdsrydxflic-python-imports-check-hook.sh.drv:{out}
                      + /nix/store/hwvs07sxxj1wwbc3flklys65avfrqwgk-python-imports-check-hook.sh.drv:{out}
                      • Input derivations differ but have already been compared
                          python3-3.13.13
                      • Skipping environment comparison
                    • The input derivation named `python-runtime-deps-check-hook.sh` differs
                      - /nix/store/g85jac5zlx04dwyw9d5d7kimydbnlc2f-python-runtime-deps-check-hook.sh.drv:{out}
                      + /nix/store/5ps9dam8z92c127hp12rs2zxgqmw8drk-python-runtime-deps-check-hook.sh.drv:{out}
                      • The set of input derivation names do not match:
                          - python3.13-bootstrap-packaging-25.0
                          + python3.13-bootstrap-packaging-26.1
                      • Input derivations differ but have already been compared
                          python3-3.13.13
                      • Skipping environment comparison
                    • The input derivation named `python3.13-flit-core-3.12.0` differs
                      - /nix/store/akyj01injv8sgiy1kx6vd86hsbsp5m08-python3.13-flit-core-3.12.0.drv:{out}
                      + /nix/store/pzx20nwdham1w6v4y9ldjrynibqhxbmk-python3.13-flit-core-3.12.0.drv:{out}
                      • The input derivation named `wrap-python-hook` differs
                        - /nix/store/9nbcj3yywyxf5paya0qmhsi9n8c1f7pc-wrap-python-hook.drv:{out}
                        + /nix/store/7jsc5xwds50wry721wk1kl7z4771r773-wrap-python-hook.drv:{out}
                        • Input derivations differ but have already been compared
                            python3-3.13.13
                        • Skipping environment comparison
                      • Input derivations differ but have already been compared
                          ensure-newer-sources-hook
                          pypa-build-hook.sh
                          pypa-install-hook
                          python-imports-check-hook.sh
                          python-runtime-deps-check-hook.sh
                          python3-3.13.13
                      • Skipping environment comparison
                    • Input derivations differ but have already been compared
                        ensure-newer-sources-hook
                        python3-3.13.13
                        wrap-python-hook
                    • Skipping environment comparison
                  • Skipping environment comparison
                • The input derivation named `python-catch-conflicts-hook` differs
                  - /nix/store/5z8racfrhqq8pxrjlmngys37kfham33c-python-catch-conflicts-hook.drv:{out}
                  + /nix/store/j0np6cbr6qc46jnxsx6nlvsy5ixxdzcq-python-catch-conflicts-hook.drv:{out}
                  • Input derivations differ but have already been compared
                      python3-3.13.13
                  • Skipping environment comparison
                • The input derivation named `setuptools-build-hook` differs
                  - /nix/store/a2ag4swhy4ss18asr2n511n0jlcjm8m5-setuptools-build-hook.drv:{out}
                  + /nix/store/zrlbf0n9wdwlgd1fg2syskvhbp1ssh8r-setuptools-build-hook.drv:{out}
                  • The input derivation named `python3.13-setuptools-80.10.1` differs
                    - /nix/store/0w1jcwbwarj274p8fz4dyfm3g3nv7yb4-python3.13-setuptools-80.10.1.drv:{out}
                    + /nix/store/4g8ljsdh02slhxfzzn4gi31sz6npcygn-python3.13-setuptools-80.10.1.drv:{out}
                    • The input derivation named `pypa-build-hook.sh` differs
                      - /nix/store/0wmri0lx0zfxa481g1bgnrg5n9iqbkgg-pypa-build-hook.sh.drv:{out}
                      + /nix/store/5kjmaihrvai38j1p8al9izhyddhgrnzr-pypa-build-hook.sh.drv:{out}
                      • The input derivation named `python3.13-build-1.4.4` differs
                        - /nix/store/0d1afxq3jsngz7ajkfkdg6a73n5h4xlk-python3.13-build-1.4.4.drv:{out}
                        + /nix/store/gsvisd4yqazl47461fsb4kgi8p6rvm1f-python3.13-build-1.4.4.drv:{out}
                        • The set of input derivation names do not match:
                            - python3.13-packaging-25.0
                            + python3.13-packaging-26.1
                        • The input derivation named `python-relax-deps-hook` differs
                          - /nix/store/smqr8jgji6vrc130vpa1xmi61vya0di0-python-relax-deps-hook.drv:{out}
                          + /nix/store/zfk6hr3zr9c4rinszbd320q2b4pycy8v-python-relax-deps-hook.drv:{out}
                          • The input derivation named `python3.13-wheel-0.46.1` differs
                            - /nix/store/7wqkcahzg15ynm5hxansk0cp43sycncf-python3.13-wheel-0.46.1.drv:{out}
                            + /nix/store/qwy3ak55sgwns9yhls20l3kf7n660bns-python3.13-wheel-0.46.1.drv:{out}
                            • Input derivations differ but have already been compared
                                ensure-newer-sources-hook
                                pypa-build-hook.sh
                                pypa-install-hook
                                python-imports-check-hook.sh
                                python-runtime-deps-check-hook.sh
                                python3-3.13.13
                                python3.13-flit-core-3.12.0
                                wrap-python-hook
                            • Skipping environment comparison
                          • Input derivations differ but have already been compared
                              python3-3.13.13
                          • Skipping environment comparison
                        • The input derivation named `python3.13-pyproject-hooks-1.2.0` differs
                          - /nix/store/rslhx9vf7ryhdbkh9clx7b377nswazsz-python3.13-pyproject-hooks-1.2.0.drv:{out}
                          + /nix/store/xdz5lnv07xhaxbk2610l63ywmd8bwv0v-python3.13-pyproject-hooks-1.2.0.drv:{out}
                          • Input derivations differ but have already been compared
                              ensure-newer-sources-hook
                              pypa-build-hook.sh
                              pypa-install-hook
                              python-imports-check-hook.sh
                              python-runtime-deps-check-hook.sh
                              python3-3.13.13
                              python3.13-flit-core-3.12.0
                              wrap-python-hook
                          • Skipping environment comparison
                        • Input derivations differ but have already been compared
                            ensure-newer-sources-hook
                            pypa-build-hook.sh
                            pypa-install-hook
                            python-imports-check-hook.sh
                            python-runtime-deps-check-hook.sh
                            python3-3.13.13
                            python3.13-flit-core-3.12.0
                            wrap-python-hook
                        • Skipping environment comparison
                      • Input derivations differ but have already been compared
                          python3.13-wheel-0.46.1
                      • Skipping environment comparison
                    • The input derivation named `python-runtime-deps-check-hook.sh` differs
                      - /nix/store/3cm2ayph84mb3fkbhxkviwliav2167lk-python-runtime-deps-check-hook.sh.drv:{out}
                      + /nix/store/xv4k9a5lg09qiya6409w3sv40ssfx819-python-runtime-deps-check-hook.sh.drv:{out}
                      • The set of input derivation names do not match:
                          - python3.13-packaging-25.0
                          + python3.13-packaging-26.1
                      • Input derivations differ but have already been compared
                          python3-3.13.13
                      • Skipping environment comparison
                    • Input derivations differ but have already been compared
                        ensure-newer-sources-hook
                        pypa-install-hook
                        python-imports-check-hook.sh
                        python3-3.13.13
                        wrap-python-hook
                    • Skipping environment comparison
                  • Input derivations differ but have already been compared
                      python3-3.13.13
                      python3.13-wheel-0.46.1
                  • Skipping environment comparison
                • Input derivations differ but have already been compared
                    python-imports-check-hook.sh
                    python3-3.13.13
                    wrap-python-hook
                • Skipping environment comparison
              • The input derivation named `ninja-1.13.2` differs
                - /nix/store/zfc0a724a33jqjm5859vnskvi1fwkndh-ninja-1.13.2.drv:{out}
                + /nix/store/kkbib8gqssm4h2bdjxp9syj87pb5hfd7-ninja-1.13.2.drv:{out}
                • The input derivation named `re2c-4.5.1` differs
                  - /nix/store/zy4shj8nmpfg2pdir210wdqc76fhnqv8-re2c-4.5.1.drv:{out}
                  + /nix/store/3aj24wf8f4icgh6zq7531m4ml90whwx1-re2c-4.5.1.drv:{out}
                  • Input derivations differ but have already been compared
                      python3-3.13.13
                  • Skipping environment comparison
                • Input derivations differ but have already been compared
                    python3-3.13.13
                • Skipping environment comparison
              • Skipping environment comparison
            • The input derivation named `xcbuild-0.1.1-unstable-2019-11-20` differs
              - /nix/store/cgk4wcxxghdwkh6m3d21hfzdppbpwzgi-xcbuild-0.1.1-unstable-2019-11-20.drv:{out,xcrun}
              + /nix/store/mkk0wmmqjkif6gmvdn052dwfsm0fwm8h-xcbuild-0.1.1-unstable-2019-11-20.drv:{out,xcrun}
              • The input derivation named `cmake-minimal-4.1.2` differs
                - /nix/store/shrmpfixhbjd20pb1499x0m1vizz24xr-cmake-minimal-4.1.2.drv:{out}
                + /nix/store/4lgqd2cqcr274w22znbmy4cil5nifyif-cmake-minimal-4.1.2.drv:{out}
                • The input derivation named `darwin-binary-paths.patch` differs
                  - /nix/store/hb7p08z2hqnyv1s0svqg4k2ma1w3h83a-darwin-binary-paths.patch.drv:{out}
                  + /nix/store/zspqzbv2yz6hra383m45ivpmwikjqzgn-darwin-binary-paths.patch.drv:{out}
                  • The set of input derivation names do not match:
                      - system_cmds-1026.140.2
                      + system_cmds-1039
                  • The environments do not match:
                      buildPhase=''
                      runHook preBuild
                      
                      target=$out
                      if test -n "$dir"; then
                          target=$out/$dir/$name
                          mkdir -p $out/$dir
                      fi
                      
                      substitute "$src" "$target" --replace-fail @sw_vers@ /nix/store/ci40nn8zsdxbwsyb8kpm3pd1jfws0r3b-DarwinTools-1/bin/sw_vers --replace-fail @vm_stat@ ←/nix/store/h34gicw2rq7123j41f82avpk16r7hs9d-system_cmds-1026.140.2/bin/vm_stat←→/nix/store/jdjiagcq2f2ncn5ri390c6bh6vbkg8i4-system_cmds-1039/bin/vm_stat→
                      
                      if test -n "$isExecutable"; then
                          chmod +x $target
                      fi
                      
                      runHook postBuild
                  ''
                • The input derivation named `darwin-bsd-binary-paths.patch` differs
                  - /nix/store/7hyr1mcgry3g6zgyiq7wl9sxir3agdrj-darwin-bsd-binary-paths.patch.drv:{out}
                  + /nix/store/d56lsklsdq0mqxg6xa088ab6r79n8y53-darwin-bsd-binary-paths.patch.drv:{out}
                  • The set of input derivation names do not match:
                      - ps-adv_cmds-235
                      - sysctl-system_cmds-1026.140.2
                      + ps-adv_cmds-237
                      + sysctl-system_cmds-1039
                  • The environments do not match:
                      buildPhase=''
                      runHook preBuild
                      
                      target=$out
                      if test -n "$dir"; then
                          target=$out/$dir/$name
                          mkdir -p $out/$dir
                      fi
                      
                      substitute "$src" "$target" --replace-fail @ps@ ←/nix/store/glamgryciyi0my9b0fnw6s3qf3w2p7ii-ps-adv_cmds-235/bin/ps←→/nix/store/7jswmm9yjy31b2sk764dxxxqzh0in1mk-ps-adv_cmds-237/bin/ps→ --replace-fail @sysctl@ ←/nix/store/0a05q900h3hism0v04bvh9z8lhqyyx42-sysctl-system_cmds-1026.140.2/bin/sysctl←→/nix/store/y4kdqad46nfd5sv0qippqh736gh40drh-sysctl-system_cmds-1039/bin/sysctl→
                      
                      if test -n "$isExecutable"; then
                          chmod +x $target
                      fi
                      
                      runHook postBuild
                  ''
                • Skipping environment comparison
              • Input derivations differ but have already been compared
                  libxml2-2.15.2
                  ninja-1.13.2
              • Skipping environment comparison
            • Input derivations differ but have already been compared
                macOS-SDK-14.4
            • Skipping environment comparison
          • The input derivation named `bootstrap-stage-xclang-stdenv-darwin` differs
            - /nix/store/qva6diqnabigmkkdrzz8ssf3431vlg0f-bootstrap-stage-xclang-stdenv-darwin.drv:{out}
            + /nix/store/1fj9c2w71j9z01zwjws1q0prmb1czg26-bootstrap-stage-xclang-stdenv-darwin.drv:{out}
            • The input derivation named `locale-118` differs
              - /nix/store/2gf85a70hczh7h906gn703m1byz0bxcc-locale-118.drv:{out}
              + /nix/store/h95fcgcgsaygxzpmyww71ashkdx0j0p5-locale-118.drv:{out}
              • The set of input derivation names do not match:
                  - adv_cmds-235
                  + adv_cmds-237
              • The environments do not match:
                  nativeBuildInputs=''
                  ←/nix/store/r48vvj1s67kd2abrw4jhkrdl2sl0hypz-adv_cmds-235←→/nix/store/ykhsylc9pp698y0y7ddcwwywhwvmx5pi-adv_cmds-237→ /nix/store/16pmd75kcd6q1grizm42hfn1q502xkys-bmake-20260313
              ''
            • Skipping environment comparison
          • The input derivation named `cctools-binutils-darwin-wrapper-1010.6` differs
            - /nix/store/ms6gpl15z82l08bx5kgcgnxby2bhwakk-cctools-binutils-darwin-wrapper-1010.6.drv:{out}
            + /nix/store/azij5q3sv0vkzn1k2vjndbqdd284zkan-cctools-binutils-darwin-wrapper-1010.6.drv:{out}
            • The input derivation named `cctools-binutils-darwin-1010.6` differs
              - /nix/store/lkzhaxij100szrnsbz55x7sjcfsmccyx-cctools-binutils-darwin-1010.6.drv:{out}
              + /nix/store/1br1wszk0hh0c12b992419gm4sp9slq4-cctools-binutils-darwin-1010.6.drv:{out}
              • The input derivation named `cctools-1010.6` differs
                - /nix/store/pz9bh0i4p0dhhvr7qld9dgmndzgsl7yv-cctools-1010.6.drv:{out}
                + /nix/store/jncqdmsiksrjc65bwhhqfm1pc06l6c2r-cctools-1010.6.drv:{out}
                • The input derivation named `bootstrap-stage-xclang-stdenv-darwin` differs
                  - /nix/store/4dyi9fhzgja93xl3z8nm9qa6srl7a7n0-bootstrap-stage-xclang-stdenv-darwin.drv:{out}
                  + /nix/store/4p0dnf62f09fzzdv31kmd724dl2yg10i-bootstrap-stage-xclang-stdenv-darwin.drv:{out}
                  • The input derivation named `bootstrap-stage0-clang-wrapper-boot` differs
                    - /nix/store/kpda7zr3p9cylyc0v7qwl6ax4ybmdv1f-bootstrap-stage0-clang-wrapper-boot.drv:{out}
                    + /nix/store/1vb2d97z44wzb69lrz52mfn254iwivp3-bootstrap-stage0-clang-wrapper-boot.drv:{out}
                    • The input derivation named `cctools-binutils-darwin-wrapper-boot` differs
                      - /nix/store/bifjmkl7v19fxs7sgm3pl8y4dha18hih-cctools-binutils-darwin-wrapper-boot.drv:{out}
                      + /nix/store/yqdps98ii8z22md0k7k6wfyq3if1bilz-cctools-binutils-darwin-wrapper-boot.drv:{out}
                      • The input derivation named `gnugrep-3.12` differs
                        - /nix/store/5gvhnc5bxhccnw17sb6q7b5j4nm7arjy-gnugrep-3.12.drv:{out}
                        + /nix/store/mfpzxww28vpsrj9iw6xnk4gbyy7y17cp-gnugrep-3.12.drv:{out}
                        • The set of input derivation names do not match:
                            - libiconv-109.100.2
                            + libiconv-113
                        • The environments do not match:
                            buildInputs=''
                            /nix/store/3kxysgqayfvhg59vymak58ci8q6y9pfs-pcre2-10.46-dev ←/nix/store/74q2shinkmw8brhjpyzlhz3kjbkb5lk8-libiconv-109.100.2-dev←→/nix/store/kcf8g8m43gdjxrk5l8fb0dpassrkmq0g-libiconv-113-dev→ /nix/store/1a4pds70ssvby4n9my8xngjipl40izzs-bash-5.3p9-dev
                        ''
                      • Input derivations differ but have already been compared
                          apple-sdk-14.4
                      • Skipping environment comparison
                    • Input derivations differ but have already been compared
                        apple-sdk-14.4
                        gnugrep-3.12
                    • Skipping environment comparison
                  • Input derivations differ but have already been compared
                      apple-sdk-14.4
                      locale-118
                  • Skipping environment comparison
                • The input derivation named `clang-21.1.8` differs
                  - /nix/store/lz8jif0c6g6b0pmaislli15fcgc90jnw-clang-21.1.8.drv:{out}
                  + /nix/store/m4m0z8csx8kfr0xn15pa94wsgpv7nrx6-clang-21.1.8.drv:{out}
                  • The input derivation named `clang-at-least-16-LLVMgold-path.patch` differs
                    - /nix/store/ps62j2fzkd75df5z8s77bhyagggsgzl1-clang-at-least-16-LLVMgold-path.patch.drv:{out}
                    + /nix/store/hl766l3gvpr4pcrq5ixqdf1ygj4a44wn-clang-at-least-16-LLVMgold-path.patch.drv:{out}
                    • The input derivation named `llvm-21.1.8` differs
                      - /nix/store/x2vp8rrlwyf5djb138flsrgmnliaz6q6-llvm-21.1.8.drv:{lib}
                      + /nix/store/f1fa1ijsh6yc6bzi678rw3p8d8cnirfm-llvm-21.1.8.drv:{lib}
                      • The input derivation named `DarwinTools-1` differs
                        - /nix/store/69ib4kchszv80c3qy5sg93yf7mwafyq0-DarwinTools-1.drv:{out}
                        + /nix/store/ikrpgrkkkyf39ry5xfqfam9gsxmzrsi5-DarwinTools-1.drv:{out}
                        • Input derivations differ but have already been compared
                            bootstrap-stage-xclang-stdenv-darwin
                        • Skipping environment comparison
                      • The input derivation named `libbfd-plugin-api-header` differs
                        - /nix/store/8z27jv2q0y9gmdnwd56v1k4yi1rlbs31-libbfd-plugin-api-header.drv:{out}
                        + /nix/store/p7syak8nv2gqiqvcwl01d3yr24g1phnn-libbfd-plugin-api-header.drv:{out}
                        • Input derivations differ but have already been compared
                            bootstrap-stage-xclang-stdenv-darwin
                        • Skipping environment comparison
                      • The input derivation named `llvm-src-21.1.8` differs
                        - /nix/store/6h59hqwfsqwy55gbqcqs46w9v2fndglk-llvm-src-21.1.8.drv:{out}
                        + /nix/store/aqgnmlv9wz0q22lmzwjp9hladdyd1csk-llvm-src-21.1.8.drv:{out}
                        • Input derivations differ but have already been compared
                            bootstrap-stage-xclang-stdenv-darwin
                        • Skipping environment comparison
                      • The input derivation named `llvm-tblgen-21.1.8` differs
                        - /nix/store/3l2sm5kl94v45zcaz36n4cc792bjx59z-llvm-tblgen-21.1.8.drv:{out}
                        + /nix/store/2r0g31vw3jissv43p3w75q6spsddf9cx-llvm-tblgen-21.1.8.drv:{out}
                        • The input derivation named `llvm-tblgen-src-21.1.8` differs
                          - /nix/store/mg2l2i4q0qfgi24i41aliv5ks8ghbkgs-llvm-tblgen-src-21.1.8.drv:{out}
                          + /nix/store/ngyhhcq0814x8faj8k48gvas4x40f7hx-llvm-tblgen-src-21.1.8.drv:{out}
                          • Input derivations differ but have already been compared
                              bootstrap-stage-xclang-stdenv-darwin
                          • Skipping environment comparison
                        • The input derivation named `update-autotools-gnu-config-scripts-hook` differs
                          - /nix/store/1biahj1whzw3iv09m5i1jlysq50wn82c-update-autotools-gnu-config-scripts-hook.drv:{out}
                          + /nix/store/n6l9vx8rqj6k09wvmqxwh1pr799gjs94-update-autotools-gnu-config-scripts-hook.drv:{out}
                          • The input derivation named `gnu-config-2024-01-01` differs
                            - /nix/store/ihmd0227cyy07qks36f65kvgiy9aa83m-gnu-config-2024-01-01.drv:{out}
                            + /nix/store/80pk3q8gzsklmygbfxqb81xd6ksc0hkc-gnu-config-2024-01-01.drv:{out}
                            • Input derivations differ but have already been compared
                                bootstrap-stage-xclang-stdenv-darwin
                            • Skipping environment comparison
                          • Input derivations differ but have already been compared
                              bootstrap-stage-xclang-stdenv-darwin
                          • Skipping environment comparison
                        • Input derivations differ but have already been compared
                            bootstrap-stage-xclang-stdenv-darwin
                            cmake-minimal-4.1.2
                            ninja-1.13.2
                            python3-3.13.13
                        • Skipping environment comparison
                      • Input derivations differ but have already been compared
                          bootstrap-stage-xclang-stdenv-darwin
                          cmake-minimal-4.1.2
                          libxml2-2.15.2
                          ninja-1.13.2
                          python3-3.13.13
                          update-autotools-gnu-config-scripts-hook
                      • Skipping environment comparison
                    • Input derivations differ but have already been compared
                        bootstrap-stage-xclang-stdenv-darwin
                    • Skipping environment comparison
                  • The input derivation named `clang-src-21.1.8` differs
                    - /nix/store/9lf6yang15j3appqcgbx4kgimpqplfk6-clang-src-21.1.8.drv:{out}
                    + /nix/store/6qxjgkzdvlkdvhvifbix16604ay9hmk0-clang-src-21.1.8.drv:{out}
                    • Input derivations differ but have already been compared
                        bootstrap-stage-xclang-stdenv-darwin
                    • Skipping environment comparison
                  • The input derivation named `fix-darwin-dylib-names-hook` differs
                    - /nix/store/01f1xvvxmws9s64c0djsxgsbas2pvl7q-fix-darwin-dylib-names-hook.drv:{out}
                    + /nix/store/92c2mxhpfq5cg7k29bw1hjgnbnnfj5qx-fix-darwin-dylib-names-hook.drv:{out}
                    • Input derivations differ but have already been compared
                        bootstrap-stage-xclang-stdenv-darwin
                    • Skipping environment comparison
                  • The input derivation named `llvm-21.1.8` differs
                    - /nix/store/x2vp8rrlwyf5djb138flsrgmnliaz6q6-llvm-21.1.8.drv:{dev,lib}
                    + /nix/store/f1fa1ijsh6yc6bzi678rw3p8d8cnirfm-llvm-21.1.8.drv:{dev,lib}
                    • Input derivations differ but have already been compared
                        DarwinTools-1
                        bootstrap-stage-xclang-stdenv-darwin
                        cmake-minimal-4.1.2
                        libbfd-plugin-api-header
                        libxml2-2.15.2
                        llvm-src-21.1.8
                        llvm-tblgen-21.1.8
                        ninja-1.13.2
                        python3-3.13.13
                        update-autotools-gnu-config-scripts-hook
                    • Skipping environment comparison
                  • Input derivations differ but have already been compared
                      bootstrap-stage-xclang-stdenv-darwin
                      cmake-minimal-4.1.2
                      libxml2-2.15.2
                      llvm-tblgen-21.1.8
                      ninja-1.13.2
                      python3-3.13.13
                  • Skipping environment comparison
                • The input derivation named `ld64-956.6` differs
                  - /nix/store/lxfg5l3nld6hriq68d81m5hhhqgvhngg-ld64-956.6.drv:{dev,out}
                  + /nix/store/nvcp86xs40m8gw4k6k2453h8hs9crrl7-ld64-956.6.drv:{dev,out}
                  • The input derivation named `xcode-project-check-hook` differs
                    - /nix/store/gi5ch7qqgsc78pribpippzyx3naavfi0-xcode-project-check-hook.drv:{out}
                    + /nix/store/5b4kn8y859fnqaawvlib9w2gilsc1wnx-xcode-project-check-hook.drv:{out}
                    • Input derivations differ but have already been compared
                        bootstrap-stage-xclang-stdenv-darwin
                    • Skipping environment comparison
                  • Input derivations differ but have already been compared
                      bootstrap-stage-xclang-stdenv-darwin
                      cmake-minimal-4.1.2
                      libxml2-2.15.2
                      llvm-21.1.8
                      meson-1.10.2
                      ninja-1.13.2
                      xar-minimal-501
                  • Skipping environment comparison
                • The input derivation named `xar-minimal-501` differs
                  - /nix/store/wxd7a4dj12lhjkjpqb6k7xjjmd4nl39m-xar-minimal-501.drv:{lib}
                  + /nix/store/hn3arkd4j3nwb59hhk588i8qrqbvmm28-xar-minimal-501.drv:{lib}
                  • Input derivations differ but have already been compared
                      libxml2-2.15.2
                  • Skipping environment comparison
                • Input derivations differ but have already been compared
                    llvm-21.1.8
                    meson-1.10.2
                    ninja-1.13.2
                • Skipping environment comparison
              • The input derivation named `ld64-956.6` differs
                - /nix/store/lxfg5l3nld6hriq68d81m5hhhqgvhngg-ld64-956.6.drv:{out}
                + /nix/store/nvcp86xs40m8gw4k6k2453h8hs9crrl7-ld64-956.6.drv:{out}
                • Input derivations differ but have already been compared
                    bootstrap-stage-xclang-stdenv-darwin
                    cmake-minimal-4.1.2
                    libxml2-2.15.2
                    llvm-21.1.8
                    meson-1.10.2
                    ninja-1.13.2
                    xar-minimal-501
                    xcode-project-check-hook
                • Skipping environment comparison
              • The input derivation named `llvm-21.1.8` differs
                - /nix/store/x2vp8rrlwyf5djb138flsrgmnliaz6q6-llvm-21.1.8.drv:{out}
                + /nix/store/f1fa1ijsh6yc6bzi678rw3p8d8cnirfm-llvm-21.1.8.drv:{out}
                • Input derivations differ but have already been compared
                    DarwinTools-1
                    bootstrap-stage-xclang-stdenv-darwin
                    cmake-minimal-4.1.2
                    libbfd-plugin-api-header
                    libxml2-2.15.2
                    llvm-src-21.1.8
                    llvm-tblgen-21.1.8
                    ninja-1.13.2
                    python3-3.13.13
                    update-autotools-gnu-config-scripts-hook
                • Skipping environment comparison
              • The input derivation named `make-shell-wrapper-hook` differs
                - /nix/store/hv6w0mwr87h62hbk5j8fbfxhbdlb7jad-make-shell-wrapper-hook.drv:{out}
                + /nix/store/svl8v9nid4dvzg9ia2s0dgg61q99kxy2-make-shell-wrapper-hook.drv:{out}
                • The input derivation named `die-hook` differs
                  - /nix/store/83bi2rbgli15h5xvlwwxl9hfnp5n0nwp-die-hook.drv:{out}
                  + /nix/store/l71vy8ffkwwqx0c4r79snhn9y216pnjg-die-hook.drv:{out}
                  • Input derivations differ but have already been compared
                      bootstrap-stage-xclang-stdenv-darwin
                  • Skipping environment comparison
                • Input derivations differ but have already been compared
                    bootstrap-stage-xclang-stdenv-darwin
                • Skipping environment comparison
              • Input derivations differ but have already been compared
                  bootstrap-stage-xclang-stdenv-darwin
                  clang-21.1.8
              • Skipping environment comparison
            • The input derivation named `expand-response-params` differs
              - /nix/store/s8yh17nfb9kahyk76fc2f7jibfb6bv3a-expand-response-params.drv:{out}
              + /nix/store/3jjgaqssj2s5jqb2fd4qvlvfsjmkhl8j-expand-response-params.drv:{out}
              • Input derivations differ but have already been compared
                  bootstrap-stage-xclang-stdenv-darwin
              • Skipping environment comparison
            • Input derivations differ but have already been compared
                apple-sdk-14.4
                bootstrap-stage-xclang-stdenv-darwin
                gnugrep-3.12
            • Skipping environment comparison
          • The input derivation named `clang-21.1.8` differs
            - /nix/store/lz8jif0c6g6b0pmaislli15fcgc90jnw-clang-21.1.8.drv:{lib,out}
            + /nix/store/m4m0z8csx8kfr0xn15pa94wsgpv7nrx6-clang-21.1.8.drv:{lib,out}
            • Input derivations differ but have already been compared
                bootstrap-stage-xclang-stdenv-darwin
                clang-at-least-16-LLVMgold-path.patch
                clang-src-21.1.8
                cmake-minimal-4.1.2
                fix-darwin-dylib-names-hook
                libxml2-2.15.2
                llvm-21.1.8
                llvm-tblgen-21.1.8
                ninja-1.13.2
                python3-3.13.13
            • Skipping environment comparison
          • The input derivation named `compiler-rt-libc-21.1.8` differs
            - /nix/store/pa49m4nvybdry7ajrp9k8d6pshclq75a-compiler-rt-libc-21.1.8.drv:{dev,out}
            + /nix/store/44jc8hd3xiz2qbpk8hq7b1cqpxf1v37g-compiler-rt-libc-21.1.8.drv:{dev,out}
            • The input derivation named `bootstrap-stage-xclang-stdenv-darwin` differs
              - /nix/store/31933cabbrcgg0rln0dkd5zrjln691cl-bootstrap-stage-xclang-stdenv-darwin.drv:{out}
              + /nix/store/67bsax2xghrgkp6anv3j13n0cdr0qqxv-bootstrap-stage-xclang-stdenv-darwin.drv:{out}
              • The input derivation named `clang-wrapper-21.1.8` differs
                - /nix/store/cywsd6841pi6wsils5d83isnq72n3ssl-clang-wrapper-21.1.8.drv:{out}
                + /nix/store/kyrzcvbir9i96v6l9fdjwkn9qgcwh1zv-clang-wrapper-21.1.8.drv:{out}
                • The set of input derivation names do not match:
                    - libcxx-20.1.0+apple-sdk-26.0
                    + libcxx-21.1.6+apple-sdk-26.4
                • The input derivation named `compiler-rt-21.1.8` differs
                  - /nix/store/c1ll2r3fswss4jx6rj9yicxgg28gq6c3-compiler-rt-21.1.8.drv:{dev,out}
                  + /nix/store/11dwrzrgm7yg1illrq2iijqd0qzxmzh5-compiler-rt-21.1.8.drv:{dev,out}
                  • The input derivation named `bootstrap-stage-xclang-stdenv-darwin` differs
                    - /nix/store/4yz9b12c5ixfgh8akb6ghpy5vlvdwyfk-bootstrap-stage-xclang-stdenv-darwin.drv:{out}
                    + /nix/store/zjpa712psry58sdp06vb0fr71wkd86yv-bootstrap-stage-xclang-stdenv-darwin.drv:{out}
                    • The input derivation named `clang-wrapper-21.1.8` differs
                      - /nix/store/6bfzn1zz906bwhcsldpxmrcgg5cg3677-clang-wrapper-21.1.8.drv:{out}
                      + /nix/store/9075r2cgpd1g002mkagsgqyx59xxrcy0-clang-wrapper-21.1.8.drv:{out}
                      • The input derivation named `cctools-binutils-darwin-wrapper-1010.6` differs
                        - /nix/store/w9pz3691brfxbr254w6skj2jqp7dgdhm-cctools-binutils-darwin-wrapper-1010.6.drv:{out}
                        + /nix/store/5x4bs5mkwpr7l294kb5f5chhriirbaky-cctools-binutils-darwin-wrapper-1010.6.drv:{out}
                        • Input derivations differ but have already been compared
                            apple-sdk-14.4
                            bootstrap-stage-xclang-stdenv-darwin
                            cctools-binutils-darwin-1010.6
                            expand-response-params
                            gnugrep-3.12
                        • Skipping environment comparison
                      • Input derivations differ but have already been compared
                          apple-sdk-14.4
                          bootstrap-stage-xclang-stdenv-darwin
                          clang-21.1.8
                          expand-response-params
                          gnugrep-3.12
                      • Skipping environment comparison
                    • Input derivations differ but have already been compared
                        apple-sdk-14.4
                        locale-118
                    • Skipping environment comparison
                  • The input derivation named `compiler-rt-src-21.1.8` differs
                    - /nix/store/9m6ksrmxvldn1rd3d0zw7il42v1irhmd-compiler-rt-src-21.1.8.drv:{out}
                    + /nix/store/lazgacx81lbxydchyl1zi5xi1cg8ccbf-compiler-rt-src-21.1.8.drv:{out}
                    • Input derivations differ but have already been compared
                        bootstrap-stage-xclang-stdenv-darwin
                    • Skipping environment comparison
                  • Input derivations differ but have already been compared
                      cctools-binutils-darwin-1010.6
                      cctools-binutils-darwin-wrapper-1010.6
                      cmake-minimal-4.1.2
                      ninja-1.13.2
                      python3-3.13.13
                  • Skipping environment comparison
                • Input derivations differ but have already been compared
                    apple-sdk-14.4
                    bootstrap-stage-xclang-stdenv-darwin
                    cctools-binutils-darwin-wrapper-1010.6
                    clang-21.1.8
                    expand-response-params
                    gnugrep-3.12
                • Skipping environment comparison
              • Input derivations differ but have already been compared
                  apple-sdk-14.4
                  locale-118
              • Skipping environment comparison
            • Input derivations differ but have already been compared
                cctools-binutils-darwin-1010.6
                cctools-binutils-darwin-wrapper-1010.6
                cmake-minimal-4.1.2
                compiler-rt-src-21.1.8
                ninja-1.13.2
                python3-3.13.13
            • Skipping environment comparison
          • Input derivations differ but have already been compared
              expand-response-params
              gnugrep-3.12
          • Skipping environment comparison
        • The input derivation named `file-5.45` differs
          - /nix/store/rglbam546hz8kyh5mwa8ndyp4l0asw7d-file-5.45.drv:{out}
          + /nix/store/fbd8zk1r6l2nj7x09m12092zysjgwy6j-file-5.45.drv:{out}
          • Input derivations differ but have already been compared
              bootstrap-stage-xclang-stdenv-darwin
              update-autotools-gnu-config-scripts-hook
          • Skipping environment comparison
        • The input derivation named `locale-118` differs
          - /nix/store/kghrwavq9f3akmd0fahi72xjv8b531q5-locale-118.drv:{out}
          + /nix/store/svq43xzrngk6bh0g630n66zv3nbk7nb1-locale-118.drv:{out}
          • The set of input derivation names do not match:
              - adv_cmds-235
              + adv_cmds-237
          • Input derivations differ but have already been compared
              bootstrap-stage-xclang-stdenv-darwin
          • Skipping environment comparison
        • Input derivations differ but have already been compared
            gnu-config-2024-01-01
            update-autotools-gnu-config-scripts-hook
        • Skipping environment comparison
      • The input derivation named `update-autotools-gnu-config-scripts-hook` differs
        - /nix/store/4r9lbzhk8wbbhsak3qamsc8nprjby3zl-update-autotools-gnu-config-scripts-hook.drv:{out}
        + /nix/store/ii1ws82kbln2z5j4c8wl36flsgd2nhws-update-autotools-gnu-config-scripts-hook.drv:{out}
        • The input derivation named `bootstrap-stage2-stdenv-darwin` differs
          - /nix/store/wjfjhwbd3vang9smhavbkbcbln3c1lk8-bootstrap-stage2-stdenv-darwin.drv:{out}
          + /nix/store/rgqibqgw9v7k3madi8r1bn06w8ym297g-bootstrap-stage2-stdenv-darwin.drv:{out}
          • Input derivations differ but have already been compared
              file-5.45
              gnu-config-2024-01-01
              locale-118
              update-autotools-gnu-config-scripts-hook
          • Skipping environment comparison
        • The input derivation named `gnu-config-2024-01-01` differs
          - /nix/store/y3cdcn60w06w2n5glh4m26f3x8zazya8-gnu-config-2024-01-01.drv:{out}
          + /nix/store/9nasq8njrzhx2kb98qrygchr447fxsrl-gnu-config-2024-01-01.drv:{out}
          • The input derivation named `bootstrap-stage2-stdenv-darwin` differs
            - /nix/store/vglnv8jynjq6z5k88qc18hpsd5j7dxwm-bootstrap-stage2-stdenv-darwin.drv:{out}
            + /nix/store/wzna2160y3papmhxq79zpg8lrx1xc0gl-bootstrap-stage2-stdenv-darwin.drv:{out}
            • Input derivations differ but have already been compared
                apple-sdk-14.4
                clang-wrapper-21.1.8
                file-5.45
                gnu-config-2024-01-01
                locale-118
                update-autotools-gnu-config-scripts-hook
            • Skipping environment comparison
          • Skipping environment comparison
        • Skipping environment comparison
      • Input derivations differ but have already been compared
          cctools-binutils-darwin-wrapper-1010.6
          clang-wrapper-21.1.8
      • Skipping environment comparison
    • The input derivation named `bootstrap-stage3-stdenv-darwin` differs
      - /nix/store/z3vrka5jp0pfzazaf1yv035ip61nwk5x-bootstrap-stage3-stdenv-darwin.drv:{out}
      + /nix/store/xkjf8x3l737f34hza82iw3z5d2psw6b0-bootstrap-stage3-stdenv-darwin.drv:{out}
      • The builders do not match
          - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
          + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
      • The input derivation named `file-5.45` differs
        - /nix/store/vjbzhm4zhlkws1p3x6dl65w9dldq4mmb-file-5.45.drv:{out}
        + /nix/store/3ijc9h0yvyfzs6m4iqb81xzpd3w11bmi-file-5.45.drv:{out}
        • The input derivation named `zlib-1.3.2` differs
          - /nix/store/za1wkfpyx8rmccnk3c2sizyq76bryxcx-zlib-1.3.2.drv:{dev}
          + /nix/store/2gaffh8yivnvv5i4vylwnjmgf9myxf7r-zlib-1.3.2.drv:{dev}
          • Input derivations differ but have already been compared
              bootstrap-stage2-stdenv-darwin
          • Skipping environment comparison
        • Input derivations differ but have already been compared
            bootstrap-stage2-stdenv-darwin
            update-autotools-gnu-config-scripts-hook
        • Skipping environment comparison
      • The input derivation named `gnu-config-2024-01-01` differs
        - /nix/store/9hhhc5adqsz8wdvzzzz51dyhr1b9airj-gnu-config-2024-01-01.drv:{out}
        + /nix/store/rm16j4a9gc2sy7d85kh0jlvzxk2pliaq-gnu-config-2024-01-01.drv:{out}
        • Input derivations differ but have already been compared
            bash-5.3p9
            bootstrap-stage2-stdenv-darwin
        • Skipping environment comparison
      • The input derivation named `locale-118` differs
        - /nix/store/w03cl5iiczs89n4bdx0k72iy89411g0h-locale-118.drv:{out}
        + /nix/store/8c0mxdvqib7x0axl27qzckrwc0bb4blk-locale-118.drv:{out}
        • The set of input derivation names do not match:
            - adv_cmds-235
            + adv_cmds-237
        • Input derivations differ but have already been compared
            bootstrap-stage2-stdenv-darwin
        • Skipping environment comparison
      • Input derivations differ but have already been compared
          bash-5.3p9
          update-autotools-gnu-config-scripts-hook
      • Skipping environment comparison
    • Skipping environment comparison
  • The input derivation named `cctools-1010.6` differs
    - /nix/store/n14i2hj39ny3isfhp3ni68b1cqg27s5b-cctools-1010.6.drv:{libtool}
    + /nix/store/md6k8wsgsv9pnzq4sxmifh5gvvyz1h6k-cctools-1010.6.drv:{libtool}
    • The builders do not match
        - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
        + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
    • The input derivation named `bootstrap-stage3-stdenv-darwin` differs
      - /nix/store/l7pa22vnsfzzgy3rydxjrvvg0zm5wdlm-bootstrap-stage3-stdenv-darwin.drv:{out}
      + /nix/store/psv7r6dwsyigvr5kapxi4ni1v58x8b0i-bootstrap-stage3-stdenv-darwin.drv:{out}
      • The builders do not match
          - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
          + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
      • The input derivation named `apple-sdk-14.4` differs
        - /nix/store/j8s79b8m0d3m7sfmlzmj96ygki1gw7w2-apple-sdk-14.4.drv:{out}
        + /nix/store/qfghfdjpvb6kvzkyh32ygcc0336fwz9r-apple-sdk-14.4.drv:{out}
        • The set of input derivation names do not match:
            - libiconv-109.100.2
            - libresolv-91
            - libutil-72
            + libiconv-113
            + libresolv-93
            + libutil-73
        • The input derivation named `CoreSymbolication-0-unstable-2018-06-17` differs
          - /nix/store/i6m3a9n1xs1zrbbn955rmrz5243pc6fz-CoreSymbolication-0-unstable-2018-06-17.drv:{out}
          + /nix/store/znivbbkq9i9fkw1ab1wcdagbzjn3alvp-CoreSymbolication-0-unstable-2018-06-17.drv:{out}
          • Input derivations differ but have already been compared
              bootstrap-stage2-stdenv-darwin
          • Skipping environment comparison
        • The input derivation named `cctools-1010.6` differs
          - /nix/store/pz9bh0i4p0dhhvr7qld9dgmndzgsl7yv-cctools-1010.6.drv:{libtool}
          + /nix/store/jncqdmsiksrjc65bwhhqfm1pc06l6c2r-cctools-1010.6.drv:{libtool}
          • Input derivations differ but have already been compared
              bootstrap-stage-xclang-stdenv-darwin
              clang-21.1.8
              ld64-956.6
              llvm-21.1.8
              meson-1.10.2
              ninja-1.13.2
              xar-minimal-501
          • Skipping environment comparison
        • The input derivation named `cups-headers-2.4.16` differs
          - /nix/store/h67injv6qir1vi5mfj5wpg4vb99r47yx-cups-headers-2.4.16.drv:{out}
          + /nix/store/2jzzc7v139is5wypbd1y8cjvm8jn4asm-cups-headers-2.4.16.drv:{out}
          • The set of input derivation names do not match:
              - libresolv-91
              + libresolv-93
          • Input derivations differ but have already been compared
              bootstrap-stage2-stdenv-darwin
          • Skipping environment comparison
        • The input derivation named `libsbuf-14.1.0` differs
          - /nix/store/6mp21jhmkr9s78l6vjd4swmznqxpbw3j-libsbuf-14.1.0.drv:{dev}
          + /nix/store/5vnc1m2j0vmk2hjy4lbf8yxsaf39ifc3-libsbuf-14.1.0.drv:{dev}
          • Input derivations differ but have already been compared
              bootstrap-stage2-stdenv-darwin
              meson-1.10.2
              ninja-1.13.2
          • Skipping environment comparison
        • The input derivation named `llvm-21.1.8` differs
          - /nix/store/x2vp8rrlwyf5djb138flsrgmnliaz6q6-llvm-21.1.8.drv:{dev}
          + /nix/store/f1fa1ijsh6yc6bzi678rw3p8d8cnirfm-llvm-21.1.8.drv:{dev}
          • Input derivations differ but have already been compared
              DarwinTools-1
              bootstrap-stage-xclang-stdenv-darwin
              cmake-minimal-4.1.2
              libbfd-plugin-api-header
              libxml2-2.15.2
              llvm-src-21.1.8
              llvm-tblgen-21.1.8
              ninja-1.13.2
              python3-3.13.13
              update-autotools-gnu-config-scripts-hook
          • Skipping environment comparison
        • The input derivation named `ncurses-6.6` differs
          - /nix/store/3m6pqyp9gga9mj9i0cd35v505fkg3zyj-ncurses-6.6.drv:{dev}
          + /nix/store/9v95q193fas1cyz8yxdrm8py3w184gpl-ncurses-6.6.drv:{dev}
          • The builders do not match
              - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
              + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
          • The input derivation named `bootstrap-stage2-stdenv-darwin` differs
            - /nix/store/mlmyvv85arl6drjkj73hxir0fl87w8xp-bootstrap-stage2-stdenv-darwin.drv:{out}
            + /nix/store/sadryxnrbww3w1hzjx6s86cjxlg3023l-bootstrap-stage2-stdenv-darwin.drv:{out}
            • The builders do not match
                - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
                + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
            • Input derivations differ but have already been compared
                apple-sdk-14.4
                bash-5.3p9
                clang-wrapper-21.1.8
                file-5.45
                gnu-config-2024-01-01
                locale-118
                update-autotools-gnu-config-scripts-hook
            • Skipping environment comparison
          • Input derivations differ but have already been compared
              bash-5.3p9
              update-autotools-gnu-config-scripts-hook
          • Skipping environment comparison
        • The input derivation named `sdk-hook.sh` differs
          - /nix/store/i8bhmly4fqjkgib0rqv2kh84v9jj08kd-sdk-hook.sh.drv:{out}
          + /nix/store/prz5sj9rlj632c7rx7j5md5hmfsdjfml-sdk-hook.sh.drv:{out}
          • Input derivations differ but have already been compared
              bootstrap-stage2-stdenv-darwin
          • Skipping environment comparison
        • The input derivation named `xcbuild-0.1.1-unstable-2019-11-20` differs
          - /nix/store/jilfc0gn4dzwwvgyndx4fgfhkpi1szjp-xcbuild-0.1.1-unstable-2019-11-20.drv:{out,xcrun}
          + /nix/store/6gr8p2bzybwj925zqmddhqzp4ck2mymp-xcbuild-0.1.1-unstable-2019-11-20.drv:{out,xcrun}
          • The input derivation named `libpng-apng-1.6.56` differs
            - /nix/store/sr07mw9z973403mw356hkysylxamw8bx-libpng-apng-1.6.56.drv:{dev}
            + /nix/store/md2g5ja0gd4yknzs8px799rrlal593gc-libpng-apng-1.6.56.drv:{dev}
            • Input derivations differ but have already been compared
                bootstrap-stage2-stdenv-darwin
                zlib-1.3.2
            • Skipping environment comparison
          • The input derivation named `libxml2-2.15.2` differs
            - /nix/store/ds4mmlwar8jh0z75iy5pgwhjarbn0rbz-libxml2-2.15.2.drv:{dev}
            + /nix/store/g0zv85z6vkqd8hyss2kykzq30x0f5gch-libxml2-2.15.2.drv:{dev}
            • The set of input derivation names do not match:
                - libiconv-109.100.2
                + libiconv-113
            • The input derivation named `autoreconf-hook` differs
              - /nix/store/xfivgxia0zdpwrnxyrms0110s6h3fwzx-autoreconf-hook.drv:{out}
              + /nix/store/z49r2lmqld99xfv936id6qch3wpkhxjx-autoreconf-hook.drv:{out}
              • Input derivations differ but have already been compared
                  bootstrap-stage2-stdenv-darwin
              • Skipping environment comparison
            • The input derivation named `find-xml-catalogs-hook` differs
              - /nix/store/r0qhhp3r7hibsjry31bhw1b214gqnhzm-find-xml-catalogs-hook.drv:{out}
              + /nix/store/hj6fd1mqyiaf8cs3prp7g68sg9ilj93x-find-xml-catalogs-hook.drv:{out}
              • Input derivations differ but have already been compared
                  bootstrap-stage2-stdenv-darwin
              • Skipping environment comparison
            • Input derivations differ but have already been compared
                bootstrap-stage2-stdenv-darwin
            • Skipping environment comparison
          • The input derivation named `make-binary-wrapper-hook` differs
            - /nix/store/f99qvcxyj7rqfcad8vhdfb26c8wl6j46-make-binary-wrapper-hook.drv:{out}
            + /nix/store/lglqdgnkrd41pcxrf91pa1gzblgq3n7y-make-binary-wrapper-hook.drv:{out}
            • The input derivation named `die-hook` differs
              - /nix/store/3nhisn8yv0a52arkp62r4sdraxjhb4sj-die-hook.drv:{out}
              + /nix/store/sgc9nk688ripx8i5mc6jam25h2yrhx07-die-hook.drv:{out}
              • Input derivations differ but have already been compared
                  bootstrap-stage2-stdenv-darwin
              • Skipping environment comparison
            • Input derivations differ but have already been compared
                bootstrap-stage2-stdenv-darwin
                clang-wrapper-21.1.8
            • Skipping environment comparison
          • Input derivations differ but have already been compared
              bootstrap-stage2-stdenv-darwin
              cmake-minimal-4.1.2
              ninja-1.13.2
              zlib-1.3.2
          • Skipping environment comparison
        • Input derivations differ but have already been compared
            bootstrap-stage2-stdenv-darwin
            cctools-binutils-darwin-1010.6
            macOS-SDK-14.4
        • Skipping environment comparison
      • The input derivation named `clang-wrapper-21.1.8` differs
        - /nix/store/giaavc81cdv3wlfxw43pqyssai67qjjn-clang-wrapper-21.1.8.drv:{out}
        + /nix/store/40kf6mbg61wmgdfw4y5gvw2i1zwxpxa4-clang-wrapper-21.1.8.drv:{out}
        • The set of input derivation names do not match:
            - libcxx-20.1.0+apple-sdk-26.0
            + libcxx-21.1.6+apple-sdk-26.4
        • The input derivation named `cctools-binutils-darwin-wrapper-1010.6` differs
          - /nix/store/3d02kix5l9knsdgg62cvs08hj6ywg5x5-cctools-binutils-darwin-wrapper-1010.6.drv:{out}
          + /nix/store/6wzwckpz0w6q4bdsvix5bv3sc90pfs13-cctools-binutils-darwin-wrapper-1010.6.drv:{out}
          • The input derivation named `expand-response-params` differs
            - /nix/store/gxh0j4as17jmdzfak68clsf98cxac4hv-expand-response-params.drv:{out}
            + /nix/store/57rmh8m07wqqd0x7m5y260fpx6i5iy51-expand-response-params.drv:{out}
            • Input derivations differ but have already been compared
                bootstrap-stage2-stdenv-darwin
            • Skipping environment comparison
          • The input derivation named `libSystem-B` differs
            - /nix/store/6la6zxf84h32k6vxvkjgqsb2pzf2xkam-libSystem-B.drv:{out}
            + /nix/store/9ic10h18g1bdbhj9dc5g3irra8xyrjcq-libSystem-B.drv:{out}
            • Input derivations differ but have already been compared
                bootstrap-stage2-stdenv-darwin
            • Skipping environment comparison
          • Input derivations differ but have already been compared
              apple-sdk-14.4
              bash-5.3p9
              bootstrap-stage2-stdenv-darwin
              cctools-binutils-darwin-1010.6
              gnugrep-3.12
          • Skipping environment comparison
        • Input derivations differ but have already been compared
            apple-sdk-14.4
            bash-5.3p9
            bootstrap-stage2-stdenv-darwin
            clang-21.1.8
            compiler-rt-libc-21.1.8
            expand-response-params
            gnugrep-3.12
            libSystem-B
        • Skipping environment comparison
      • Input derivations differ but have already been compared
          bash-5.3p9
          file-5.45
          gnu-config-2024-01-01
          locale-118
          update-autotools-gnu-config-scripts-hook
      • Skipping environment comparison
    • The input derivation named `clang-21.1.8` differs
      - /nix/store/1z5rzypscqqjml288i01sw53i7z51lhn-clang-21.1.8.drv:{out}
      + /nix/store/5vz1mbg7fizswcdx23s54hl9mbzqysa7-clang-21.1.8.drv:{out}
      • The builders do not match
          - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
          + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
      • The input derivation named `clang-at-least-16-LLVMgold-path.patch` differs
        - /nix/store/c4a59b4wgmlkxg5bhwl4hz85ybx3nqss-clang-at-least-16-LLVMgold-path.patch.drv:{out}
        + /nix/store/xfscp54dbxv1jcgz7llrld16nr14yk25-clang-at-least-16-LLVMgold-path.patch.drv:{out}
        • The builders do not match
            - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
            + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
        • The input derivation named `llvm-21.1.8` differs
          - /nix/store/lifq7q6a36bfq50xjprcdjn7z8cj7swq-llvm-21.1.8.drv:{lib}
          + /nix/store/jqw6lsy4drr8c6bx948a9jabnkwmbq65-llvm-21.1.8.drv:{lib}
          • The builders do not match
              - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
              + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
          • The set of input derivation names do not match:
              - sysctl-system_cmds-1026.140.2
              + sysctl-system_cmds-1039
          • The input derivation named `DarwinTools-1` differs
            - /nix/store/9phndmpn64sg4fcaz2ci8pszb3mhq8vk-DarwinTools-1.drv:{out}
            + /nix/store/30laac85wn50r5yz0qqf5l1aydxkv1hz-DarwinTools-1.drv:{out}
            • The builders do not match
                - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
                + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
            • Input derivations differ but have already been compared
                bash-5.3p9
                bootstrap-stage3-stdenv-darwin
            • Skipping environment comparison
          • The input derivation named `libbfd-plugin-api-header` differs
            - /nix/store/amsihxhhqlskpm6nxgg9534rh2b07qj6-libbfd-plugin-api-header.drv:{out}
            + /nix/store/mhz8rhswzn7wvysdm3qyrg9yzv7vgz1r-libbfd-plugin-api-header.drv:{out}
            • The builders do not match
                - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
                + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
            • Input derivations differ but have already been compared
                bash-5.3p9
                bootstrap-stage3-stdenv-darwin
            • Skipping environment comparison
          • The input derivation named `libffi-40` differs
            - /nix/store/3mcqy0gapw197lnk0cbwx547p59z5gl1-libffi-40.drv:{dev}
            + /nix/store/jz4n8d27jkg7whz4s52l9b853f463axi-libffi-40.drv:{dev}
            • The builders do not match
                - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
                + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
            • The input derivation named `autoreconf-hook` differs
              - /nix/store/wc4h9n1jkz851ai81rzmn5ilwzk7m479-autoreconf-hook.drv:{out}
              + /nix/store/g1drydclz5yn5cxgpg8vqgra8h8hml82-autoreconf-hook.drv:{out}
              • The builders do not match
                  - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
                  + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
              • Input derivations differ but have already been compared
                  bash-5.3p9
                  bootstrap-stage3-stdenv-darwin
              • Skipping environment comparison
            • The input derivation named `bootstrap-stage3-stdenv-darwin` differs
              - /nix/store/pbq2a8ima290khn7m28df5qh4q52lbmv-bootstrap-stage3-stdenv-darwin.drv:{out}
              + /nix/store/amwqdfrzk9ymla82xvixq5rkhn9bfyhg-bootstrap-stage3-stdenv-darwin.drv:{out}
              • The builders do not match
                  - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
                  + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
              • The input derivation named `apple-sdk-14.4` differs
                - /nix/store/7951f26x9y1fgvp22lqf1kaf929p1ikh-apple-sdk-14.4.drv:{out}
                + /nix/store/c6c6dlj193dlhabdppnqqzc23f90vjqz-apple-sdk-14.4.drv:{out}
                • Input derivations differ but have already been compared
                    CoreSymbolication-0-unstable-2018-06-17
                    bootstrap-stage2-stdenv-darwin
                    llvm-21.1.8
                    macOS-SDK-14.4
                    sdk-hook.sh
                • Skipping environment comparison
              • Input derivations differ but have already been compared
                  bash-5.3p9
                  clang-wrapper-21.1.8
                  file-5.45
                  gnu-config-2024-01-01
                  locale-118
                  update-autotools-gnu-config-scripts-hook
              • Skipping environment comparison
            • Input derivations differ but have already been compared
                bash-5.3p9
            • Skipping environment comparison
          • The input derivation named `llvm-src-21.1.8` differs
            - /nix/store/nvi1njhr9shnb0aklxghak6k6wdg7z83-llvm-src-21.1.8.drv:{out}
            + /nix/store/w0gsbxl6g7qwr5pw6nq4kg2jm7p40vpq-llvm-src-21.1.8.drv:{out}
            • The builders do not match
                - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
                + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
            • Input derivations differ but have already been compared
                bash-5.3p9
                bootstrap-stage3-stdenv-darwin
            • Skipping environment comparison
          • The input derivation named `llvm-tblgen-21.1.8` differs
            - /nix/store/4iwd6gx9h3w79a998bzpc2yckabb569s-llvm-tblgen-21.1.8.drv:{out}
            + /nix/store/s8nr3qwyrg0vxvrz9j9jsbykyzy92xjc-llvm-tblgen-21.1.8.drv:{out}
            • The builders do not match
                - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
                + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
            • The input derivation named `llvm-tblgen-src-21.1.8` differs
              - /nix/store/x1q7ryrd777y2jpspw65rk66fqkp9ak4-llvm-tblgen-src-21.1.8.drv:{out}
              + /nix/store/an8qbwziv4yxcwvgina5qjxxzkmvask4-llvm-tblgen-src-21.1.8.drv:{out}
              • The builders do not match
                  - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
                  + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
              • Input derivations differ but have already been compared
                  bash-5.3p9
                  bootstrap-stage3-stdenv-darwin
              • Skipping environment comparison
            • The input derivation named `update-autotools-gnu-config-scripts-hook` differs
              - /nix/store/vl6vcz13fz9pa5ifs1n9qhdb3xp6mwbb-update-autotools-gnu-config-scripts-hook.drv:{out}
              + /nix/store/f470sffmbsw00ckb1nbwapzbzwfngqpy-update-autotools-gnu-config-scripts-hook.drv:{out}
              • The builders do not match
                  - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
                  + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
              • The input derivation named `gnu-config-2024-01-01` differs
                - /nix/store/pxs6dj0pnr0y1aq4jvjj7c5lkic1yy1k-gnu-config-2024-01-01.drv:{out}
                + /nix/store/ksckz6gml281f4z17x36dvl29j75k0wx-gnu-config-2024-01-01.drv:{out}
                • The builders do not match
                    - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
                    + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
                • Input derivations differ but have already been compared
                    bash-5.3p9
                    bootstrap-stage3-stdenv-darwin
                • Skipping environment comparison
              • Input derivations differ but have already been compared
                  bash-5.3p9
                  bootstrap-stage3-stdenv-darwin
              • Skipping environment comparison
            • Input derivations differ but have already been compared
                bash-5.3p9
                bootstrap-stage3-stdenv-darwin
                cmake-minimal-4.1.2
                ninja-1.13.2
                python3-3.13.13
            • Skipping environment comparison
          • The input derivation named `python3-3.13.13-env` differs
            - /nix/store/2m199c369150ahl0fsjdlbsr6d30w37s-python3-3.13.13-env.drv:{out}
            + /nix/store/9y2fix27c3v6a71dngly6m18fhkqck7w-python3-3.13.13-env.drv:{out}
            • The input derivation named `python3.13-psutil-7.2.2` differs
              - /nix/store/c8z87pfd4f25far0wly81gmrbq3jcxpj-python3.13-psutil-7.2.2.drv:{out}
              + /nix/store/543mm57pk1n45dpxajdpi8qmdarbslcn-python3.13-psutil-7.2.2.drv:{out}
              • Input derivations differ but have already been compared
                  ensure-newer-sources-hook
                  pypa-build-hook.sh
                  pypa-install-hook
                  python-catch-conflicts-hook
                  python-imports-check-hook.sh
                  python-runtime-deps-check-hook.sh
                  python3-3.13.13
                  python3.13-setuptools-80.10.1
                  wrap-python-hook
              • Skipping environment comparison
            • Input derivations differ but have already been compared
                python3-3.13.13
            • Skipping environment comparison
          • Input derivations differ but have already been compared
              bash-5.3p9
              bootstrap-stage3-stdenv-darwin
              cmake-minimal-4.1.2
              libxml2-2.15.2
              ncurses-6.6
              ninja-1.13.2
              update-autotools-gnu-config-scripts-hook
              zlib-1.3.2
          • Skipping environment comparison
        • Input derivations differ but have already been compared
            bash-5.3p9
            bootstrap-stage3-stdenv-darwin
        • Skipping environment comparison
      • The input derivation named `clang-src-21.1.8` differs
        - /nix/store/1dx229r2sr36m37jvcchkcxsviszb7ic-clang-src-21.1.8.drv:{out}
        + /nix/store/afqih0pwpnvamdjnnj8xyn870182w3md-clang-src-21.1.8.drv:{out}
        • The builders do not match
            - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
            + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
        • Input derivations differ but have already been compared
            bash-5.3p9
            bootstrap-stage3-stdenv-darwin
        • Skipping environment comparison
      • The input derivation named `fix-darwin-dylib-names-hook` differs
        - /nix/store/raahxmmbpc66bhgb5m9r4pxq6agq538q-fix-darwin-dylib-names-hook.drv:{out}
        + /nix/store/ajcbbw43nvdzg48gi9gswnkc2lp311ir-fix-darwin-dylib-names-hook.drv:{out}
        • The builders do not match
            - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
            + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
        • Input derivations differ but have already been compared
            bash-5.3p9
            bootstrap-stage3-stdenv-darwin
        • Skipping environment comparison
      • The input derivation named `llvm-21.1.8` differs
        - /nix/store/lifq7q6a36bfq50xjprcdjn7z8cj7swq-llvm-21.1.8.drv:{dev,lib}
        + /nix/store/jqw6lsy4drr8c6bx948a9jabnkwmbq65-llvm-21.1.8.drv:{dev,lib}
        • The builders do not match
            - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
            + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
        • The set of input derivation names do not match:
            - sysctl-system_cmds-1026.140.2
            + sysctl-system_cmds-1039
        • Input derivations differ but have already been compared
            DarwinTools-1
            bash-5.3p9
            bootstrap-stage3-stdenv-darwin
            cmake-minimal-4.1.2
            libbfd-plugin-api-header
            libffi-40
            libxml2-2.15.2
            llvm-src-21.1.8
            llvm-tblgen-21.1.8
            ncurses-6.6
            ninja-1.13.2
            python3-3.13.13-env
            update-autotools-gnu-config-scripts-hook
            zlib-1.3.2
        • Skipping environment comparison
      • Input derivations differ but have already been compared
          bash-5.3p9
          bootstrap-stage3-stdenv-darwin
          cmake-minimal-4.1.2
          libxml2-2.15.2
          llvm-tblgen-21.1.8
          ninja-1.13.2
          python3-3.13.13
      • Skipping environment comparison
    • The input derivation named `ld64-956.6` differs
      - /nix/store/2zawxnhnxc65p4x5czjxnqi4nnw5bsks-ld64-956.6.drv:{dev,out}
      + /nix/store/kb6x19kxqj0ckacd1xd4wfhm0j39fjnz-ld64-956.6.drv:{dev,out}
      • The builders do not match
          - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
          + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
      • The input derivation named `openssl-3.6.2` differs
        - /nix/store/1926p11a39rnrjlvn9y10cmv27l4993c-openssl-3.6.2.drv:{dev}
        + /nix/store/7jqcbgw7d9g0iscc5aafn01idnpy74sb-openssl-3.6.2.drv:{dev}
        • The builders do not match
            - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
            + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
        • The input derivation named `coreutils-9.10` differs
          - /nix/store/6x6f3a78v5ksq82jy42729jyc0rpsjaz-coreutils-9.10.drv:{out}
          + /nix/store/xlv21ikcs1gscpzaip5ijqsb6q5ccps3-coreutils-9.10.drv:{out}
          • The builders do not match
              - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
              + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
          • The input derivation named `gmp-with-cxx-6.3.0` differs
            - /nix/store/cqikncmrf35mlwc0cdx3qlmwvwcqwcc3-gmp-with-cxx-6.3.0.drv:{dev}
            + /nix/store/hw61n2zmbqn6wq0hdip0ihrkdy6myz2m-gmp-with-cxx-6.3.0.drv:{dev}
            • The builders do not match
                - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
                + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
            • Input derivations differ but have already been compared
                bash-5.3p9
                bootstrap-stage3-stdenv-darwin
                clang-wrapper-21.1.8
            • Skipping environment comparison
          • The input derivation named `xz-5.8.3` differs
            - /nix/store/vx8vd13hzjv3d8jsa1mfqxdif24771mb-xz-5.8.3.drv:{bin}
            + /nix/store/5iqpfgs6r8g6m6xbdw3mpcgccxxxq54q-xz-5.8.3.drv:{bin}
            • The builders do not match
                - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
                + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
            • Input derivations differ but have already been compared
                bash-5.3p9
                bootstrap-stage3-stdenv-darwin
            • Skipping environment comparison
          • Input derivations differ but have already been compared
              bash-5.3p9
              bootstrap-stage3-stdenv-darwin
          • Skipping environment comparison
        • The input derivation named `make-binary-wrapper-hook` differs
          - /nix/store/b30wpk9zzl6hixdnf0hspsiizlaph1aj-make-binary-wrapper-hook.drv:{out}
          + /nix/store/hniiqnqnzdgpb3i7dmdq3lk8v76bvwy3-make-binary-wrapper-hook.drv:{out}
          • The builders do not match
              - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
              + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
          • The input derivation named `die-hook` differs
            - /nix/store/n9v0xpvpfg3bawhsl2q6pmqq8ij7kpp4-die-hook.drv:{out}
            + /nix/store/h8c66zgf6sfz9hq7cdh9jh372shh4cl7-die-hook.drv:{out}
            • The builders do not match
                - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
                + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
            • Input derivations differ but have already been compared
                bash-5.3p9
                bootstrap-stage3-stdenv-darwin
            • Skipping environment comparison
          • Input derivations differ but have already been compared
              bash-5.3p9
              bootstrap-stage3-stdenv-darwin
              clang-wrapper-21.1.8
          • Skipping environment comparison
        • Input derivations differ but have already been compared
            bash-5.3p9
            bootstrap-stage3-stdenv-darwin
        • Skipping environment comparison
      • The input derivation named `xar-minimal-501` differs
        - /nix/store/d2cxz8rlmc4vzqms856g1p9nbn6cg3p1-xar-minimal-501.drv:{dev}
        + /nix/store/nghfkkzs6js5aikyg99gaw1rba0bc616-xar-minimal-501.drv:{dev}
        • The builders do not match
            - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
            + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
        • The input derivation named `bzip2-1.0.8` differs
          - /nix/store/i74i1d0zmgja7m102b7ncj4cwl66a9k6-bzip2-1.0.8.drv:{dev}
          + /nix/store/56z6xf6gajbdmj9jlwdps0fq5q3i8sy3-bzip2-1.0.8.drv:{dev}
          • The builders do not match
              - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
              + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
          • Input derivations differ but have already been compared
              autoreconf-hook
              bash-5.3p9
              bootstrap-stage3-stdenv-darwin
          • Skipping environment comparison
        • The input derivation named `xz-5.8.3` differs
          - /nix/store/vx8vd13hzjv3d8jsa1mfqxdif24771mb-xz-5.8.3.drv:{dev}
          + /nix/store/5iqpfgs6r8g6m6xbdw3mpcgccxxxq54q-xz-5.8.3.drv:{dev}
          • The builders do not match
              - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
              + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
          • Input derivations differ but have already been compared
              bash-5.3p9
              bootstrap-stage3-stdenv-darwin
          • Skipping environment comparison
        • Input derivations differ but have already been compared
            autoreconf-hook
            bash-5.3p9
            bootstrap-stage3-stdenv-darwin
            libxml2-2.15.2
            openssl-3.6.2
            zlib-1.3.2
        • Skipping environment comparison
      • The input derivation named `xcode-project-check-hook` differs
        - /nix/store/b5l23bb6p53314dmmaw5cx75ch94zy1j-xcode-project-check-hook.drv:{out}
        + /nix/store/0nk4a1385si9gkx2qw09mlz5kfbx1hfq-xcode-project-check-hook.drv:{out}
        • The builders do not match
            - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
            + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
        • Input derivations differ but have already been compared
            bash-5.3p9
            bootstrap-stage3-stdenv-darwin
            openssl-3.6.2
        • Skipping environment comparison
      • Input derivations differ but have already been compared
          bash-5.3p9
          bootstrap-stage3-stdenv-darwin
          cmake-minimal-4.1.2
          libxml2-2.15.2
          llvm-21.1.8
          meson-1.10.2
          ninja-1.13.2
      • Skipping environment comparison
    • The input derivation named `xar-minimal-501` differs
      - /nix/store/d2cxz8rlmc4vzqms856g1p9nbn6cg3p1-xar-minimal-501.drv:{lib}
      + /nix/store/nghfkkzs6js5aikyg99gaw1rba0bc616-xar-minimal-501.drv:{lib}
      • The builders do not match
          - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
          + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
      • Input derivations differ but have already been compared
          autoreconf-hook
          bash-5.3p9
          bootstrap-stage3-stdenv-darwin
          bzip2-1.0.8
          libxml2-2.15.2
          openssl-3.6.2
          xz-5.8.3
          zlib-1.3.2
      • Skipping environment comparison
    • Input derivations differ but have already been compared
        bash-5.3p9
        llvm-21.1.8
        meson-1.10.2
        ninja-1.13.2
        openssl-3.6.2
    • Skipping environment comparison
  • The input derivation named `cctools-binutils-darwin-1010.6` differs
    - /nix/store/sc3pydzz7mcg0gbj5hyhbqvffdsrpl29-cctools-binutils-darwin-1010.6.drv:{out}
    + /nix/store/fncyn5ls90ig025i5l9cgg6zvs1jxjrf-cctools-binutils-darwin-1010.6.drv:{out}
    • The builders do not match
        - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
        + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
    • The input derivation named `cctools-1010.6` differs
      - /nix/store/n14i2hj39ny3isfhp3ni68b1cqg27s5b-cctools-1010.6.drv:{out}
      + /nix/store/md6k8wsgsv9pnzq4sxmifh5gvvyz1h6k-cctools-1010.6.drv:{out}
      • The builders do not match
          - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
          + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
      • Input derivations differ but have already been compared
          bash-5.3p9
          bootstrap-stage3-stdenv-darwin
          clang-21.1.8
          ld64-956.6
          llvm-21.1.8
          meson-1.10.2
          ninja-1.13.2
          openssl-3.6.2
          xar-minimal-501
      • Skipping environment comparison
    • The input derivation named `ld64-956.6` differs
      - /nix/store/2zawxnhnxc65p4x5czjxnqi4nnw5bsks-ld64-956.6.drv:{out}
      + /nix/store/kb6x19kxqj0ckacd1xd4wfhm0j39fjnz-ld64-956.6.drv:{out}
      • The builders do not match
          - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
          + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
      • Input derivations differ but have already been compared
          bash-5.3p9
          bootstrap-stage3-stdenv-darwin
          cmake-minimal-4.1.2
          libxml2-2.15.2
          llvm-21.1.8
          meson-1.10.2
          ninja-1.13.2
          openssl-3.6.2
          xar-minimal-501
          xcode-project-check-hook
      • Skipping environment comparison
    • The input derivation named `llvm-21.1.8` differs
      - /nix/store/lifq7q6a36bfq50xjprcdjn7z8cj7swq-llvm-21.1.8.drv:{out}
      + /nix/store/jqw6lsy4drr8c6bx948a9jabnkwmbq65-llvm-21.1.8.drv:{out}
      • The builders do not match
          - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
          + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
      • The set of input derivation names do not match:
          - sysctl-system_cmds-1026.140.2
          + sysctl-system_cmds-1039
      • Input derivations differ but have already been compared
          DarwinTools-1
          bash-5.3p9
          bootstrap-stage3-stdenv-darwin
          cmake-minimal-4.1.2
          libbfd-plugin-api-header
          libffi-40
          libxml2-2.15.2
          llvm-src-21.1.8
          llvm-tblgen-21.1.8
          ncurses-6.6
          ninja-1.13.2
          python3-3.13.13-env
          update-autotools-gnu-config-scripts-hook
          zlib-1.3.2
      • Skipping environment comparison
    • The input derivation named `make-shell-wrapper-hook` differs
      - /nix/store/ajn4b0zs9mv10lnjik8lc991if1xgzzp-make-shell-wrapper-hook.drv:{out}
      + /nix/store/sgd5r5an2l5mxk05j2abx8hyv0935niq-make-shell-wrapper-hook.drv:{out}
      • The builders do not match
          - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
          + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
      • Input derivations differ but have already been compared
          bash-5.3p9
          bootstrap-stage3-stdenv-darwin
          die-hook
      • Skipping environment comparison
    • Input derivations differ but have already been compared
        bash-5.3p9
        bootstrap-stage3-stdenv-darwin
        clang-21.1.8
    • Skipping environment comparison
  • The input derivation named `cups-headers-2.4.16` differs
    - /nix/store/x475i1pfjp2ky8risf20kh715675g700-cups-headers-2.4.16.drv:{out}
    + /nix/store/mcqi352c060y0l3zm1hb6a01lak74mbl-cups-headers-2.4.16.drv:{out}
    • The builders do not match
        - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
        + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
    • The set of input derivation names do not match:
        - libresolv-91
        + libresolv-93
    • Input derivations differ but have already been compared
        bash-5.3p9
        bootstrap-stage3-stdenv-darwin
    • Skipping environment comparison
  • The input derivation named `llvm-21.1.8` differs
    - /nix/store/lifq7q6a36bfq50xjprcdjn7z8cj7swq-llvm-21.1.8.drv:{dev}
    + /nix/store/jqw6lsy4drr8c6bx948a9jabnkwmbq65-llvm-21.1.8.drv:{dev}
    • The builders do not match
        - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
        + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
    • The set of input derivation names do not match:
        - sysctl-system_cmds-1026.140.2
        + sysctl-system_cmds-1039
    • Input derivations differ but have already been compared
        DarwinTools-1
        bash-5.3p9
        bootstrap-stage3-stdenv-darwin
        cmake-minimal-4.1.2
        libbfd-plugin-api-header
        libffi-40
        libxml2-2.15.2
        llvm-src-21.1.8
        llvm-tblgen-21.1.8
        ncurses-6.6
        ninja-1.13.2
        python3-3.13.13-env
        update-autotools-gnu-config-scripts-hook
        zlib-1.3.2
    • Skipping environment comparison
  • The input derivation named `sdk-hook.sh` differs
    - /nix/store/7lnhf27i0hxj963nb8kj3bbnb0hh3gb2-sdk-hook.sh.drv:{out}
    + /nix/store/hkadvr174fp0bsw52yb8s16ydx1vfdvz-sdk-hook.sh.drv:{out}
    • The builders do not match
        - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
        + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
    • Input derivations differ but have already been compared
        bash-5.3p9
        bootstrap-stage3-stdenv-darwin
    • Skipping environment comparison
  • Input derivations differ but have already been compared
      bash-5.3p9
      bootstrap-stage3-stdenv-darwin
      libsbuf-14.1.0
      macOS-SDK-14.4
      ncurses-6.6
      xcbuild-0.1.1-unstable-2019-11-20
  • Skipping environment comparison
• The input derivation named `bzip2-1.0.8` differs
  - /nix/store/i74i1d0zmgja7m102b7ncj4cwl66a9k6-bzip2-1.0.8.drv:{bin,out}
  + /nix/store/56z6xf6gajbdmj9jlwdps0fq5q3i8sy3-bzip2-1.0.8.drv:{bin,out}
  • The builders do not match
      - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
      + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
  • Input derivations differ but have already been compared
      autoreconf-hook
      bash-5.3p9
      bootstrap-stage3-stdenv-darwin
  • Skipping environment comparison
• The input derivation named `cctools-1010.6` differs
  - /nix/store/n14i2hj39ny3isfhp3ni68b1cqg27s5b-cctools-1010.6.drv:{libtool,out}
  + /nix/store/md6k8wsgsv9pnzq4sxmifh5gvvyz1h6k-cctools-1010.6.drv:{libtool,out}
  • The builders do not match
      - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
      + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
  • Input derivations differ but have already been compared
      bash-5.3p9
      bootstrap-stage3-stdenv-darwin
      clang-21.1.8
      ld64-956.6
      llvm-21.1.8
      meson-1.10.2
      ninja-1.13.2
      openssl-3.6.2
      xar-minimal-501
  • Skipping environment comparison
• The input derivation named `cctools-binutils-darwin-wrapper-1010.6` differs
  - /nix/store/lwa9niv24b26944dyjrzh8057j6jqxyz-cctools-binutils-darwin-wrapper-1010.6.drv:{out}
  + /nix/store/5hd3g9nqfxy146d677glb7a4w08g436v-cctools-binutils-darwin-wrapper-1010.6.drv:{out}
  • The builders do not match
      - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
      + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
  • The input derivation named `bootstrap-stage4-stdenv-darwin` differs
    - /nix/store/bq0jsw3gpwfgz3w2wmz17pyglkbs3x0g-bootstrap-stage4-stdenv-darwin.drv:{out}
    + /nix/store/2qmjx2wyz4ykb5hsn3y92jiqhqz824y3-bootstrap-stage4-stdenv-darwin.drv:{out}
    • The builders do not match
        - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
        + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
    • The input derivation named `file-5.45` differs
      - /nix/store/bhbqh6yf7qrsyp5x5w7xdarljrg09jnv-file-5.45.drv:{out}
      + /nix/store/8chr0aa9qhqbk4bif5jjklfarb4zw9xq-file-5.45.drv:{out}
      • The builders do not match
          - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
          + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
      • Input derivations differ but have already been compared
          bash-5.3p9
          bootstrap-stage3-stdenv-darwin
          update-autotools-gnu-config-scripts-hook
          zlib-1.3.2
      • Skipping environment comparison
    • The input derivation named `locale-118` differs
      - /nix/store/12spivxya9xlgpp11dal28yfw3wpdg07-locale-118.drv:{out}
      + /nix/store/8hngdl8cqgm867ac8dbaz3pd9pyvn7g5-locale-118.drv:{out}
      • The builders do not match
          - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
          + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
      • The set of input derivation names do not match:
          - adv_cmds-235
          + adv_cmds-237
      • Input derivations differ but have already been compared
          bash-5.3p9
          bootstrap-stage3-stdenv-darwin
      • Skipping environment comparison
    • Input derivations differ but have already been compared
        bash-5.3p9
        gnu-config-2024-01-01
        update-autotools-gnu-config-scripts-hook
    • Skipping environment comparison
  • The input derivation named `expand-response-params` differs
    - /nix/store/fbws38z46rnccc066fm916zhhbxc8h8v-expand-response-params.drv:{out}
    + /nix/store/2n4bgrqnf3a024aywkai0jcxgcgphabh-expand-response-params.drv:{out}
    • The builders do not match
        - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
        + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
    • The input derivation named `bootstrap-stage4-stdenv-darwin` differs
      - /nix/store/9l8380v8i4zz8dxycvqvs32n9d9njh4f-bootstrap-stage4-stdenv-darwin.drv:{out}
      + /nix/store/hqwiqws0lc6wp4jkr3f7cdw7l6ly0yi4-bootstrap-stage4-stdenv-darwin.drv:{out}
      • The builders do not match
          - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
          + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
      • The input derivation named `clang-wrapper-21.1.8` differs
        - /nix/store/6xaqsnqfphfw8v1qzsaa3wzk455kkbnj-clang-wrapper-21.1.8.drv:{out}
        + /nix/store/2q14mmrzkaq98gng7z6lnqy0g3zk5g2b-clang-wrapper-21.1.8.drv:{out}
        • The builders do not match
            - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
            + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
        • The set of input derivation names do not match:
            - libcxx-20.1.0+apple-sdk-26.0
            + libcxx-21.1.6+apple-sdk-26.4
        • The input derivation named `cctools-binutils-darwin-wrapper-1010.6` differs
          - /nix/store/0wh9wnq8447dffrvrgymi662masswgzn-cctools-binutils-darwin-wrapper-1010.6.drv:{out}
          + /nix/store/88dmxq7jlmgj4kfaisfi1xxi0v622hxr-cctools-binutils-darwin-wrapper-1010.6.drv:{out}
          • The builders do not match
              - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
              + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
          • The input derivation named `expand-response-params` differs
            - /nix/store/49792lqx43bxgy2n5z52mvwyf0msbhg1-expand-response-params.drv:{out}
            + /nix/store/mclr3sdrbwrvsjv2h074nsy6ksgjlzn6-expand-response-params.drv:{out}
            • The builders do not match
                - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
                + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
            • Input derivations differ but have already been compared
                bash-5.3p9
                bootstrap-stage3-stdenv-darwin
            • Skipping environment comparison
          • The input derivation named `gnugrep-3.12` differs
            - /nix/store/sjmcylf552846bqk1byfs4sk0nfz1xfj-gnugrep-3.12.drv:{out}
            + /nix/store/kb44fqd4qqmz5b1qbxm2dflxln06nz64-gnugrep-3.12.drv:{out}
            • The builders do not match
                - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
                + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
            • The set of input derivation names do not match:
                - libiconv-109.100.2
                + libiconv-113
            • The input derivation named `bash-5.3p9` differs
              - /nix/store/052d0ym0sfxyddpy8m215mxhpdwl97ik-bash-5.3p9.drv:{dev,out}
              + /nix/store/7n99wr0hbxipp505n54jmpj8p6jrs364-bash-5.3p9.drv:{dev,out}
              • Input derivations differ but have already been compared
                  bootstrap-stage2-stdenv-darwin
                  cctools-binutils-darwin-wrapper-1010.6
                  clang-wrapper-21.1.8
                  update-autotools-gnu-config-scripts-hook
              • Skipping environment comparison
            • The input derivation named `pcre2-10.46` differs
              - /nix/store/j8ys1sxdjqrxc4lwdhip2is8bz8q06x4-pcre2-10.46.drv:{dev}
              + /nix/store/vaxbvv044hkcwkzbh47y7fjchjxrcjpc-pcre2-10.46.drv:{dev}
              • The builders do not match
                  - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
                  + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
              • Input derivations differ but have already been compared
                  bash-5.3p9
                  bootstrap-stage3-stdenv-darwin
                  update-autotools-gnu-config-scripts-hook
              • Skipping environment comparison
            • Input derivations differ but have already been compared
                bootstrap-stage3-stdenv-darwin
                update-autotools-gnu-config-scripts-hook
            • Skipping environment comparison
          • Input derivations differ but have already been compared
              apple-sdk-14.4
              bash-5.3p9
              bootstrap-stage3-stdenv-darwin
              cctools-binutils-darwin-1010.6
              coreutils-9.10
              libSystem-B
          • Skipping environment comparison
        • The input derivation named `clang-21.1.8` differs
          - /nix/store/1z5rzypscqqjml288i01sw53i7z51lhn-clang-21.1.8.drv:{lib,out}
          + /nix/store/5vz1mbg7fizswcdx23s54hl9mbzqysa7-clang-21.1.8.drv:{lib,out}
          • The builders do not match
              - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
              + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
          • Input derivations differ but have already been compared
              bash-5.3p9
              bootstrap-stage3-stdenv-darwin
              clang-at-least-16-LLVMgold-path.patch
              clang-src-21.1.8
              cmake-minimal-4.1.2
              fix-darwin-dylib-names-hook
              libxml2-2.15.2
              llvm-21.1.8
              llvm-tblgen-21.1.8
              ninja-1.13.2
              python3-3.13.13
          • Skipping environment comparison
        • Input derivations differ but have already been compared
            apple-sdk-14.4
            bash-5.3p9
            bootstrap-stage3-stdenv-darwin
            compiler-rt-libc-21.1.8
            coreutils-9.10
            expand-response-params
            gnugrep-3.12
            libSystem-B
        • Skipping environment comparison
      • Input derivations differ but have already been compared
          apple-sdk-14.4
          bash-5.3p9
          file-5.45
          gnu-config-2024-01-01
          locale-118
          update-autotools-gnu-config-scripts-hook
      • Skipping environment comparison
    • Input derivations differ but have already been compared
        bash-5.3p9
    • Skipping environment comparison
  • Input derivations differ but have already been compared
      apple-sdk-14.4
      bash-5.3p9
      cctools-binutils-darwin-1010.6
      coreutils-9.10
      gnugrep-3.12
      libSystem-B
  • Skipping environment comparison
• The input derivation named `clang-wrapper-21.1.8` differs
  - /nix/store/d9qxb9ww1f76s8m4rmrx63fvb2zmz37c-clang-wrapper-21.1.8.drv:{out}
  + /nix/store/1bi0781bc2vhx4b3i4ymp3v7597q143g-clang-wrapper-21.1.8.drv:{out}
  • The builders do not match
      - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
      + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
  • The set of input derivation names do not match:
      - libcxx-20.1.0+apple-sdk-26.0
      + libcxx-21.1.6+apple-sdk-26.4
  • Input derivations differ but have already been compared
      apple-sdk-14.4
      bash-5.3p9
      bootstrap-stage4-stdenv-darwin
      cctools-binutils-darwin-wrapper-1010.6
      clang-21.1.8
      compiler-rt-libc-21.1.8
      coreutils-9.10
      expand-response-params
      gnugrep-3.12
      libSystem-B
  • Skipping environment comparison
• The input derivation named `diffutils-3.12` differs
  - /nix/store/hrvcndygh8ciqcdm5ipzbp8wpgjyjpb1-diffutils-3.12.drv:{out}
  + /nix/store/9cp4yh9bdbv0ghjg60n94fgs67akn326-diffutils-3.12.drv:{out}
  • The builders do not match
      - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
      + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
  • The input derivation named `update-autotools-gnu-config-scripts-hook` differs
    - /nix/store/40hyrrhgwcnx2si1g8w0ha987qdj1hqh-update-autotools-gnu-config-scripts-hook.drv:{out}
    + /nix/store/ynrd0ic1pivsh24vb7r8wh3pfwsw56hn-update-autotools-gnu-config-scripts-hook.drv:{out}
    • The builders do not match
        - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
        + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
    • The input derivation named `gnu-config-2024-01-01` differs
      - /nix/store/dvi0xrznxhgxjjwv3bgm7hzgbp1yxg0q-gnu-config-2024-01-01.drv:{out}
      + /nix/store/59f2wr0dabkyf0bfqj6v8gkvailylajj-gnu-config-2024-01-01.drv:{out}
      • The builders do not match
          - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
          + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
      • Input derivations differ but have already been compared
          bash-5.3p9
          bootstrap-stage4-stdenv-darwin
      • Skipping environment comparison
    • Input derivations differ but have already been compared
        bash-5.3p9
        bootstrap-stage4-stdenv-darwin
    • Skipping environment comparison
  • Input derivations differ but have already been compared
      bash-5.3p9
      bootstrap-stage4-stdenv-darwin
      coreutils-9.10
      xz-5.8.3
  • Skipping environment comparison
• The input derivation named `ed-1.22.5` differs
  - /nix/store/i6dql7pdi7c7xbvm1hx71i90bnxaifj3-ed-1.22.5.drv:{out}
  + /nix/store/c5gymnbhn0hrn9azzhqdinlabmykcly6-ed-1.22.5.drv:{out}
  • The builders do not match
      - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
      + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
  • The input derivation named `lzip-1.26` differs
    - /nix/store/pglbbxh8q0ksldvlhrv4rw9himncl4nx-lzip-1.26.drv:{out}
    + /nix/store/9s8i9dnkang2nmb7irady31fygw4lids-lzip-1.26.drv:{out}
    • The builders do not match
        - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
        + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
    • Input derivations differ but have already been compared
        bash-5.3p9
        bootstrap-stage4-stdenv-darwin
    • Skipping environment comparison
  • Input derivations differ but have already been compared
      bash-5.3p9
      bootstrap-stage4-stdenv-darwin
  • Skipping environment comparison
• The input derivation named `file-5.45` differs
  - /nix/store/n8fa3maxrq7dra5z70ygni51gvdvzk9r-file-5.45.drv:{out}
  + /nix/store/w81m447iaizd029sq0wr8mdgwg8871p3-file-5.45.drv:{out}
  • The builders do not match
      - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
      + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
  • Input derivations differ but have already been compared
      bash-5.3p9
      bootstrap-stage4-stdenv-darwin
      update-autotools-gnu-config-scripts-hook
      zlib-1.3.2
  • Skipping environment comparison
• The input derivation named `findutils-4.10.0` differs
  - /nix/store/m7z8j2x7yhfz2fc0x82ngzkir8kb30xq-findutils-4.10.0.drv:{out}
  + /nix/store/sdpxd78xkw4jv4k3bp0iw5awrw0yp2ya-findutils-4.10.0.drv:{out}
  • The builders do not match
      - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
      + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
  • Input derivations differ but have already been compared
      bash-5.3p9
      bootstrap-stage4-stdenv-darwin
      coreutils-9.10
      update-autotools-gnu-config-scripts-hook
  • Skipping environment comparison
• The input derivation named `gawk-5.4.0` differs
  - /nix/store/9y01fdprv3rgz9jcbk3g9sbcrmd68c15-gawk-5.4.0.drv:{out}
  + /nix/store/w2qaz636f9n9aqada9ld9dfnsyhr9spi-gawk-5.4.0.drv:{out}
  • The builders do not match
      - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
      + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
  • The input derivation named `autoreconf-hook` differs
    - /nix/store/vds042rz1mqnjw0m7vpnsd55xhbv4dpc-autoreconf-hook.drv:{out}
    + /nix/store/si39c6vd8j75y6c6lxl4xq6njpi86n8g-autoreconf-hook.drv:{out}
    • The builders do not match
        - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
        + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
    • The input derivation named `autoconf-2.73` differs
      - /nix/store/4qgvmz1lqa7iq40jw2gx9hbcrnmvjvry-autoconf-2.73.drv:{out}
      + /nix/store/638ridsmvq5n34cdr3ck7lxk6qjxq190-autoconf-2.73.drv:{out}
      • The builders do not match
          - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
          + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
      • The input derivation named `gnum4-1.4.21` differs
        - /nix/store/210i754iayq79cxcdqdg6cg4b2dzbxs1-gnum4-1.4.21.drv:{out}
        + /nix/store/zpydh2yrkm7x5dsv57kqa4r5lkvvsvr3-gnum4-1.4.21.drv:{out}
        • The builders do not match
            - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
            + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
        • Input derivations differ but have already been compared
            bash-5.3p9
            bootstrap-stage4-stdenv-darwin
        • Skipping environment comparison
      • The input derivation named `perl-5.42.0` differs
        - /nix/store/gfz4p29kfrkczh8jsfdbx271vcxh1iba-perl-5.42.0.drv:{out}
        + /nix/store/vwnrn91zx0aixnvf15qfrnb4hakg19zd-perl-5.42.0.drv:{out}
        • The builders do not match
            - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
            + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
        • The input derivation named `libxcrypt-4.5.2` differs
          - /nix/store/s62xi7j147yyrf836bi75ldhpvyrmw7a-libxcrypt-4.5.2.drv:{out}
          + /nix/store/2k0qs4a48frcavni52gsyp8qdhzas0dw-libxcrypt-4.5.2.drv:{out}
          • The builders do not match
              - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
              + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
          • The input derivation named `perl-5.42.0` differs
            - /nix/store/aifd7hbpdxf40c6qkvjpggn9c96dlsk3-perl-5.42.0.drv:{out}
            + /nix/store/pyhzgxh04q6s4f30gnnkm9a77bb6k4vc-perl-5.42.0.drv:{out}
            • The builders do not match
                - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
                + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
            • The input derivation named `zlib-1.3.2` differs
              - /nix/store/za1wkfpyx8rmccnk3c2sizyq76bryxcx-zlib-1.3.2.drv:{dev,out}
              + /nix/store/2gaffh8yivnvv5i4vylwnjmgf9myxf7r-zlib-1.3.2.drv:{dev,out}
              • Input derivations differ but have already been compared
                  bootstrap-stage2-stdenv-darwin
              • Skipping environment comparison
            • Input derivations differ but have already been compared
                apple-sdk-14.4
                bash-5.3p9
                bootstrap-stage4-stdenv-darwin
                clang-21.1.8
                clang-wrapper-21.1.8
                libSystem-B
            • Skipping environment comparison
          • Input derivations differ but have already been compared
              bash-5.3p9
              bootstrap-stage4-stdenv-darwin
          • Skipping environment comparison
        • Input derivations differ but have already been compared
            apple-sdk-14.4
            bash-5.3p9
            bootstrap-stage4-stdenv-darwin
            clang-21.1.8
            clang-wrapper-21.1.8
            libSystem-B
            zlib-1.3.2
        • Skipping environment comparison
      • The input derivation named `texinfo-7.2` differs
        - /nix/store/s61pnrslbdp2xql0a8dcfq3fk97r5j12-texinfo-7.2.drv:{out}
        + /nix/store/aii1930fs4q1zv8yg96j1h6n1hn1mzn0-texinfo-7.2.drv:{out}
        • The builders do not match
            - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
            + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
        • The input derivation named `gettext-1.0` differs
          - /nix/store/pp4xsh70p1wrp49c2wygjmjm2gffwgbm-gettext-1.0.drv:{out}
          + /nix/store/z4pmrxn2fh09xbmy8lc99mq3jllc2znf-gettext-1.0.drv:{out}
          • The builders do not match
              - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
              + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
          • The set of input derivation names do not match:
              - libiconv-109.100.2
              + libiconv-113
          • Input derivations differ but have already been compared
              bash-5.3p9
              bootstrap-stage4-stdenv-darwin
              update-autotools-gnu-config-scripts-hook
          • Skipping environment comparison
        • Input derivations differ but have already been compared
            bash-5.3p9
            bootstrap-stage4-stdenv-darwin
            clang-wrapper-21.1.8
            perl-5.42.0
            update-autotools-gnu-config-scripts-hook
        • Skipping environment comparison
      • Input derivations differ but have already been compared
          bash-5.3p9
          bootstrap-stage4-stdenv-darwin
      • Skipping environment comparison
    • The input derivation named `automake-1.18.1` differs
      - /nix/store/dy55fab95zab505pcp4yc8liw0m77k4l-automake-1.18.1.drv:{out}
      + /nix/store/b26c9j52ib0lyz1i8z8fyk3ikd8rrhxz-automake-1.18.1.drv:{out}
      • The builders do not match
          - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
          + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
      • Input derivations differ but have already been compared
          autoconf-2.73
          bash-5.3p9
          bootstrap-stage4-stdenv-darwin
          perl-5.42.0
          update-autotools-gnu-config-scripts-hook
      • Skipping environment comparison
    • The input derivation named `libtool-2.5.4` differs
      - /nix/store/spa6fqmd6ikl6njc7q7sid8c0gcxbyi7-libtool-2.5.4.drv:{out}
      + /nix/store/7l04vw489hsy4505vvpx4mb17cr8jxsd-libtool-2.5.4.drv:{out}
      • The builders do not match
          - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
          + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
      • The input derivation named `file-5.45` differs
        - /nix/store/n8fa3maxrq7dra5z70ygni51gvdvzk9r-file-5.45.drv:{dev,out}
        + /nix/store/w81m447iaizd029sq0wr8mdgwg8871p3-file-5.45.drv:{dev,out}
        • The builders do not match
            - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
            + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
        • Input derivations differ but have already been compared
            bash-5.3p9
            bootstrap-stage4-stdenv-darwin
            update-autotools-gnu-config-scripts-hook
            zlib-1.3.2
        • Skipping environment comparison
      • Input derivations differ but have already been compared
          bash-5.3p9
          bootstrap-stage4-stdenv-darwin
          gnum4-1.4.21
          update-autotools-gnu-config-scripts-hook
      • Skipping environment comparison
    • Input derivations differ but have already been compared
        bash-5.3p9
        bootstrap-stage4-stdenv-darwin
        gettext-1.0
    • Skipping environment comparison
  • The input derivation named `locale-118` differs
    - /nix/store/fksz6piwjxmyjkl5x8wqhidy4h9vavaz-locale-118.drv:{out}
    + /nix/store/dmplcvy2il6bj12zl3xcmnr60yf737j9-locale-118.drv:{out}
    • The builders do not match
        - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
        + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
    • The set of input derivation names do not match:
        - adv_cmds-235
        + adv_cmds-237
    • Input derivations differ but have already been compared
        bash-5.3p9
        bootstrap-stage4-stdenv-darwin
    • Skipping environment comparison
  • Input derivations differ but have already been compared
      bash-5.3p9
      bootstrap-stage4-stdenv-darwin
      texinfo-7.2
  • Skipping environment comparison
• The input derivation named `gmp-with-cxx-6.3.0` differs
  - /nix/store/cqikncmrf35mlwc0cdx3qlmwvwcqwcc3-gmp-with-cxx-6.3.0.drv:{out}
  + /nix/store/hw61n2zmbqn6wq0hdip0ihrkdy6myz2m-gmp-with-cxx-6.3.0.drv:{out}
  • The builders do not match
      - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
      + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
  • Input derivations differ but have already been compared
      bash-5.3p9
      bootstrap-stage3-stdenv-darwin
      clang-wrapper-21.1.8
  • Skipping environment comparison
• The input derivation named `gnumake-4.4.1` differs
  - /nix/store/2shpcfnixp4q1wmf09369j3jzvin0vbz-gnumake-4.4.1.drv:{out}
  + /nix/store/ad4vrwam28fqsnnrwzqkrn30vvpimrkg-gnumake-4.4.1.drv:{out}
  • The builders do not match
      - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
      + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
  • The input derivation named `pkg-config-wrapper-0.29.2` differs
    - /nix/store/88npphcy3kcp5xdi1h8rdn6349la94r6-pkg-config-wrapper-0.29.2.drv:{out}
    + /nix/store/kpjbh9hwmy1xgdknic6qc9glnszm93w6-pkg-config-wrapper-0.29.2.drv:{out}
    • The builders do not match
        - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
        + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
    • The input derivation named `add-flags.sh` differs
      - /nix/store/7wkkg0ayf57ycxf9m2pqa5vgf9mhw8q1-add-flags.sh.drv:{out}
      + /nix/store/2d49xmzf8p98b63zy7njp2cjkzs7z9bz-add-flags.sh.drv:{out}
      • The builders do not match
          - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
          + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
      • Input derivations differ but have already been compared
          bash-5.3p9
          bootstrap-stage4-stdenv-darwin
      • Skipping environment comparison
    • The input derivation named `pkg-config-0.29.2` differs
      - /nix/store/225vifd476s87ksf6m0bih43mywqfpxa-pkg-config-0.29.2.drv:{doc,man,out}
      + /nix/store/pjx8yhxisr8s1p1fcvwqip94irvpw0qj-pkg-config-0.29.2.drv:{doc,man,out}
      • The builders do not match
          - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
          + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
      • The set of input derivation names do not match:
          - libiconv-109.100.2
          + libiconv-113
      • Input derivations differ but have already been compared
          bash-5.3p9
          bootstrap-stage4-stdenv-darwin
      • Skipping environment comparison
    • The input derivation named `pkg-config-role-hook` differs
      - /nix/store/imzzczrvrf3fcambk3a3grp7w8xcpspy-pkg-config-role-hook.drv:{out}
      + /nix/store/xc4f5s99bgiis3m75kfvrlm4yapphmj1-pkg-config-role-hook.drv:{out}
      • The builders do not match
          - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
          + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
      • Input derivations differ but have already been compared
          bash-5.3p9
          bootstrap-stage4-stdenv-darwin
      • Skipping environment comparison
    • The input derivation named `pkgs-config-setup-hook` differs
      - /nix/store/vwnfw1mmyy899m3wpl8ksn4s5byhi5wq-pkgs-config-setup-hook.drv:{out}
      + /nix/store/cbfk986a8zjl35af2j3d650bpm17p3k6-pkgs-config-setup-hook.drv:{out}
      • The builders do not match
          - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
          + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
      • Input derivations differ but have already been compared
          bash-5.3p9
          bootstrap-stage4-stdenv-darwin
      • Skipping environment comparison
    • The input derivation named `utils.bash` differs
      - /nix/store/1h9g37wa8hs0rinxqfkbqc9raii2h5vd-utils.bash.drv:{out}
      + /nix/store/brbqaqfkn3npkll0xwpgk5sp9jpvjv11-utils.bash.drv:{out}
      • The builders do not match
          - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
          + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
      • Input derivations differ but have already been compared
          bash-5.3p9
          bootstrap-stage4-stdenv-darwin
          expand-response-params
      • Skipping environment comparison
    • Input derivations differ but have already been compared
        bash-5.3p9
        bootstrap-stage4-stdenv-darwin
    • Skipping environment comparison
  • The input derivation named `version-check-hook` differs
    - /nix/store/6d3ri39xcichx11kifhyb10hp3cik3gn-version-check-hook.drv:{out}
    + /nix/store/ks6jym3w84551093b4yyabqllm76s5zs-version-check-hook.drv:{out}
    • The builders do not match
        - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
        + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
    • Input derivations differ but have already been compared
        bash-5.3p9
        bootstrap-stage4-stdenv-darwin
        coreutils-9.10
    • Skipping environment comparison
  • Input derivations differ but have already been compared
      autoreconf-hook
      bash-5.3p9
      bootstrap-stage4-stdenv-darwin
      texinfo-7.2
  • Skipping environment comparison
• The input derivation named `gnused-4.9` differs
  - /nix/store/d5f679bd3sq9i1k5j24hjxx9m9lfg0hx-gnused-4.9.drv:{out}
  + /nix/store/qd66anrc7jff7x6pi0pi3k6js957s6n2-gnused-4.9.drv:{out}
  • The builders do not match
      - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
      + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
  • Input derivations differ but have already been compared
      bash-5.3p9
      bootstrap-stage4-stdenv-darwin
      perl-5.42.0
      update-autotools-gnu-config-scripts-hook
  • Skipping environment comparison
• The input derivation named `gnutar-1.35` differs
  - /nix/store/h7bs1hr0mmiyrnpy26cv0z1m09cm66gk-gnutar-1.35.drv:{out}
  + /nix/store/lgz298l8jh585qjb5wy0m3bbdzbcpvms-gnutar-1.35.drv:{out}
  • The builders do not match
      - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
      + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
  • Input derivations differ but have already been compared
      autoreconf-hook
      bash-5.3p9
      bootstrap-stage4-stdenv-darwin
      gettext-1.0
      version-check-hook
  • Skipping environment comparison
• The input derivation named `gzip-1.14` differs
  - /nix/store/67d4jm5kndxhk5qgm3r4hw8cjxqc2cw7-gzip-1.14.drv:{out}
  + /nix/store/ghadskajgiv8s82bmjhli4ajxy1w6hs9-gzip-1.14.drv:{out}
  • The builders do not match
      - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
      + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
  • The input derivation named `make-shell-wrapper-hook` differs
    - /nix/store/b4sd2820mbfad757v7qg7mjikinafybr-make-shell-wrapper-hook.drv:{out}
    + /nix/store/5hq13wyz0ijmbym23wf05mxhjh3yhrwz-make-shell-wrapper-hook.drv:{out}
    • The builders do not match
        - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
        + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
    • The input derivation named `die-hook` differs
      - /nix/store/52mk9a8k8l8i7f9gkja4qyjlrlzwqjrz-die-hook.drv:{out}
      + /nix/store/8dqp9wnwwh8svx3f09pz8lddsgkch92r-die-hook.drv:{out}
      • The builders do not match
          - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
          + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
      • Input derivations differ but have already been compared
          bash-5.3p9
          bootstrap-stage4-stdenv-darwin
      • Skipping environment comparison
    • Input derivations differ but have already been compared
        bash-5.3p9
        bootstrap-stage4-stdenv-darwin
    • Skipping environment comparison
  • Input derivations differ but have already been compared
      bash-5.3p9
      bootstrap-stage4-stdenv-darwin
      update-autotools-gnu-config-scripts-hook
  • Skipping environment comparison
• The input derivation named `ld64-956.6` differs
  - /nix/store/2zawxnhnxc65p4x5czjxnqi4nnw5bsks-ld64-956.6.drv:{lib,out}
  + /nix/store/kb6x19kxqj0ckacd1xd4wfhm0j39fjnz-ld64-956.6.drv:{lib,out}
  • The builders do not match
      - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
      + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
  • Input derivations differ but have already been compared
      bash-5.3p9
      bootstrap-stage3-stdenv-darwin
      cmake-minimal-4.1.2
      libxml2-2.15.2
      llvm-21.1.8
      meson-1.10.2
      ninja-1.13.2
      openssl-3.6.2
      xar-minimal-501
      xcode-project-check-hook
  • Skipping environment comparison
• The input derivation named `libffi-40` differs
  - /nix/store/3mcqy0gapw197lnk0cbwx547p59z5gl1-libffi-40.drv:{out}
  + /nix/store/jz4n8d27jkg7whz4s52l9b853f463axi-libffi-40.drv:{out}
  • The builders do not match
      - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
      + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
  • Input derivations differ but have already been compared
      autoreconf-hook
      bash-5.3p9
      bootstrap-stage3-stdenv-darwin
  • Skipping environment comparison
• The input derivation named `libsbuf-14.1.0` differs
  - /nix/store/6mp21jhmkr9s78l6vjd4swmznqxpbw3j-libsbuf-14.1.0.drv:{dev,out}
  + /nix/store/5vnc1m2j0vmk2hjy4lbf8yxsaf39ifc3-libsbuf-14.1.0.drv:{dev,out}
  • Input derivations differ but have already been compared
      bootstrap-stage2-stdenv-darwin
      meson-1.10.2
      ninja-1.13.2
  • Skipping environment comparison
• The input derivation named `libxml2-2.15.2` differs
  - /nix/store/ds4mmlwar8jh0z75iy5pgwhjarbn0rbz-libxml2-2.15.2.drv:{out}
  + /nix/store/g0zv85z6vkqd8hyss2kykzq30x0f5gch-libxml2-2.15.2.drv:{out}
  • The set of input derivation names do not match:
      - libiconv-109.100.2
      + libiconv-113
  • Input derivations differ but have already been compared
      autoreconf-hook
      bootstrap-stage2-stdenv-darwin
      find-xml-catalogs-hook
  • Skipping environment comparison
• The input derivation named `lld-21.1.8` differs
  - /nix/store/9l4g7j8l9hkp6v8qq2jnsysgjd5nganf-lld-21.1.8.drv:{out}
  + /nix/store/i6yk59pdrb7qrnfxnz2cr0p6grxi57xn-lld-21.1.8.drv:{out}
  • The builders do not match
      - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
      + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
  • The input derivation named `lld-src-21.1.8` differs
    - /nix/store/vhn9cw5php3b8cm14d385iqnzphihn3q-lld-src-21.1.8.drv:{out}
    + /nix/store/npmlhczrg6m0fz1xa1lwwi50najmn79n-lld-src-21.1.8.drv:{out}
    • The builders do not match
        - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
        + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
    • Input derivations differ but have already been compared
        bash-5.3p9
        bootstrap-stage3-stdenv-darwin
    • Skipping environment comparison
  • Input derivations differ but have already been compared
      bash-5.3p9
      bootstrap-stage3-stdenv-darwin
      cmake-minimal-4.1.2
      libxml2-2.15.2
      llvm-21.1.8
      llvm-tblgen-21.1.8
      ninja-1.13.2
  • Skipping environment comparison
• The input derivation named `llvm-21.1.8` differs
  - /nix/store/lifq7q6a36bfq50xjprcdjn7z8cj7swq-llvm-21.1.8.drv:{lib,out}
  + /nix/store/jqw6lsy4drr8c6bx948a9jabnkwmbq65-llvm-21.1.8.drv:{lib,out}
  • The builders do not match
      - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
      + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
  • The set of input derivation names do not match:
      - sysctl-system_cmds-1026.140.2
      + sysctl-system_cmds-1039
  • Input derivations differ but have already been compared
      DarwinTools-1
      bash-5.3p9
      bootstrap-stage3-stdenv-darwin
      cmake-minimal-4.1.2
      libbfd-plugin-api-header
      libffi-40
      libxml2-2.15.2
      llvm-src-21.1.8
      llvm-tblgen-21.1.8
      ncurses-6.6
      ninja-1.13.2
      python3-3.13.13-env
      update-autotools-gnu-config-scripts-hook
      zlib-1.3.2
  • Skipping environment comparison
• The input derivation named `llvm-binutils-21.1.8` differs
  - /nix/store/z01hfxlj2m95bi3mbnlp858bfrgiyq2j-llvm-binutils-21.1.8.drv:{out}
  + /nix/store/kb65nv2g83ra41j05dkaqcjrhwyj0i4g-llvm-binutils-21.1.8.drv:{out}
  • The builders do not match
      - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
      + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
  • Input derivations differ but have already been compared
      bash-5.3p9
      bootstrap-stage4-stdenv-darwin
      lld-21.1.8
      llvm-21.1.8
  • Skipping environment comparison
• The input derivation named `ncurses-6.6` differs
  - /nix/store/3m6pqyp9gga9mj9i0cd35v505fkg3zyj-ncurses-6.6.drv:{dev,man,out}
  + /nix/store/9v95q193fas1cyz8yxdrm8py3w184gpl-ncurses-6.6.drv:{dev,man,out}
  • The builders do not match
      - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
      + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
  • Input derivations differ but have already been compared
      bash-5.3p9
      bootstrap-stage2-stdenv-darwin
      update-autotools-gnu-config-scripts-hook
  • Skipping environment comparison
• The input derivation named `openpam-20230627` differs
  - /nix/store/cc6ah7gbn6w5dhgyc7hn6841prgd7g3w-openpam-20230627.drv:{out}
  + /nix/store/2b1sqj3jzzi9ahkyzyssivsz6wfp23vk-openpam-20230627.drv:{out}
  • Input derivations differ but have already been compared
      autoreconf-hook
      bootstrap-stage2-stdenv-darwin
  • Skipping environment comparison
• The input derivation named `openssl-3.6.2` differs
  - /nix/store/1926p11a39rnrjlvn9y10cmv27l4993c-openssl-3.6.2.drv:{out}
  + /nix/store/7jqcbgw7d9g0iscc5aafn01idnpy74sb-openssl-3.6.2.drv:{out}
  • The builders do not match
      - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
      + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
  • Input derivations differ but have already been compared
      bash-5.3p9
      bootstrap-stage3-stdenv-darwin
      coreutils-9.10
      make-binary-wrapper-hook
  • Skipping environment comparison
• The input derivation named `patch-2.8` differs
  - /nix/store/21j87gmbrkag2fi01gs0c8vdiskz8vsf-patch-2.8.drv:{out}
  + /nix/store/h0y345kbxv1sxh8h8f9z6nibqvsjywdy-patch-2.8.drv:{out}
  • The builders do not match
      - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
      + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
  • Input derivations differ but have already been compared
      autoreconf-hook
      bash-5.3p9
      bootstrap-stage4-stdenv-darwin
      ed-1.22.5
  • Skipping environment comparison
• The input derivation named `pcre2-10.46` differs
  - /nix/store/j8ys1sxdjqrxc4lwdhip2is8bz8q06x4-pcre2-10.46.drv:{out}
  + /nix/store/vaxbvv044hkcwkzbh47y7fjchjxrcjpc-pcre2-10.46.drv:{out}
  • The builders do not match
      - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
      + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
  • Input derivations differ but have already been compared
      bash-5.3p9
      bootstrap-stage3-stdenv-darwin
      update-autotools-gnu-config-scripts-hook
  • Skipping environment comparison
• The input derivation named `xz-5.8.3` differs
  - /nix/store/vx8vd13hzjv3d8jsa1mfqxdif24771mb-xz-5.8.3.drv:{bin,out}
  + /nix/store/5iqpfgs6r8g6m6xbdw3mpcgccxxxq54q-xz-5.8.3.drv:{bin,out}
  • The builders do not match
      - /nix/store/v4jsqsbk3z3n9m62dlsg2mbasvr9bvwm-bash-5.3p9/bin/bash
      + /nix/store/66vm6r262f3068hirdbp2jblhgs4bjvs-bash-5.3p9/bin/bash
  • Input derivations differ but have already been compared
      bash-5.3p9
      bootstrap-stage3-stdenv-darwin
  • Skipping environment comparison
• Input derivations differ but have already been compared
    bash-5.3p9
    cctools-binutils-darwin-1010.6
    clang-21.1.8
    compiler-rt-libc-21.1.8
    coreutils-9.10
    cups-headers-2.4.16
    expand-response-params
    gettext-1.0
    gnu-config-2024-01-01
    gnugrep-3.12
    libSystem-B
    locale-118
    update-autotools-gnu-config-scripts-hook
    xar-minimal-501
    xcbuild-0.1.1-unstable-2019-11-20
    zlib-1.3.2
• Skipping environment comparison
```
Skipping the failing tests would allow Hydra to build the derivation, but the actual bug would still affect the resulting binaries...

> * previous staging-next: [staging-next 2026-03-07 #497493](https://github.com/NixOS/nixpkgs/pull/497493)

It's actually https://github.com/NixOS/nixpkgs/pull/507470
