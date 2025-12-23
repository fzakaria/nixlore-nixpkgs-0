From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbfio: 20221025 -> 20240414
Date: Tue, 23 Dec 2025 02:49:39 +0000
Message-ID: <473005.c3684857887@nixpkgs.nixlore.dev>
In-Reply-To: <473005@nixpkgs.nixlore.dev>
References: <473005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473005#issuecomment-3684857887
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #473005
- Attribute: `libbfio`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).libbfio.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/jfgba3fnb0jwy9j2h2h8swn4gaz7hms1-source.drv
building '/nix/store/jfgba3fnb0jwy9j2h2h8swn4gaz7hms1-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/libyal/libbfio/releases/download/20240414/libbfio-alpha-20240414.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100  2011k 100  2011k   0     0  4094k     0  --:--:-- --:--:-- --:--:-- 12266k
source> unpacking source archive /build/libbfio-alpha-20240414.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).libbfio'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
libbfio> else \
libbfio>   package_prefix=''; \
libbfio> fi; \
libbfio> if test -n 'joachim.metz@gmail.com' || test 'joachim.metz@gmail.com' = '@'PACKAGE_BUGREPORT'@'; then \
libbfio>   msgid_bugs_address='joachim.metz@gmail.com'; \
libbfio> else \
libbfio>   msgid_bugs_address='joachim.metz@gmail.com'; \
libbfio> fi; \
libbfio> case `/nix/store/kwr2jkqrbf6gsalagrka7gb7yrn71qpi-gettext-0.25.1/bin/xgettext --version | sed 1q | sed -e 's,^[^0-9]*,,'` in \
libbfio>   '' | 0.[0-9] | 0.[0-9].* | 0.1[0-5] | 0.1[0-5].* | 0.16 | 0.16.[0-1]*) \
libbfio>     /nix/store/kwr2jkqrbf6gsalagrka7gb7yrn71qpi-gettext-0.25.1/bin/xgettext --default-domain=libbfio --directory=.. \
libbfio>       --add-comments=TRANSLATORS: \
libbfio>       --files-from=./POTFILES.in \
libbfio>       --copyright-holder='Joachim Metz' \
libbfio>       --msgid-bugs-address="$msgid_bugs_address" \
libbfio>       --keyword=_ --keyword=N_  \
libbfio>     ;; \
libbfio>   *) \
libbfio>     /nix/store/kwr2jkqrbf6gsalagrka7gb7yrn71qpi-gettext-0.25.1/bin/xgettext --default-domain=libbfio --directory=.. \
libbfio>       --add-comments=TRANSLATORS: \
libbfio>       --files-from=./POTFILES.in \
libbfio>       --copyright-holder='Joachim Metz' \
libbfio>       --package-name="${package_prefix}libbfio" \
libbfio>       --package-version='20240414' \
libbfio>       --msgid-bugs-address="$msgid_bugs_address" \
libbfio>       --keyword=_ --keyword=N_  \
libbfio>     ;; \
libbfio> esac
libbfio> test ! -f libbfio.po || { \
libbfio>   if test -f ./libbfio.pot-header; then \
libbfio>     sed -e '1,/^#$/d' < libbfio.po > libbfio.1po && \
libbfio>     cat ./libbfio.pot-header libbfio.1po > libbfio.po && \
libbfio>     rm -f libbfio.1po \
libbfio>     || exit 1; \
libbfio>   fi; \
libbfio>   if test -f ./libbfio.pot; then \
libbfio>     sed -f remove-potcdate.sed < ./libbfio.pot > libbfio.1po && \
libbfio>     sed -f remove-potcdate.sed < libbfio.po > libbfio.2po && \
libbfio>     if cmp libbfio.1po libbfio.2po >/dev/null 2>&1; then \
libbfio>       rm -f libbfio.1po libbfio.2po libbfio.po; \
libbfio>     else \
libbfio>       rm -f libbfio.1po libbfio.2po ./libbfio.pot && \
libbfio>       mv libbfio.po ./libbfio.pot; \
libbfio>     fi; \
libbfio>   else \
libbfio>     mv libbfio.po ./libbfio.pot; \
libbfio>   fi; \
libbfio> }
libbfio> make[2]: Leaving directory '/build/source/po'
libbfio> test ! -f ./libbfio.pot || \
libbfio>   test -z "" || make
libbfio> if test "libbfio" = "gettext-tools"; then \
libbfio>   /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p /nix/store/qadk5ca9m2csb0xq6pn1bbgg298cncqj-libbfio-20240414/share/gettext/po; \
libbfio>   for file in Makefile.in.in remove-potcdate.sin quot.sed boldquot.sed en@quot.header en@boldquot.header insert-header.sin Rules-quot   Makevars.template; do \
libbfio>     /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644 ./$file \
libbfio>                    /nix/store/qadk5ca9m2csb0xq6pn1bbgg298cncqj-libbfio-20240414/share/gettext/po/$file; \
libbfio>   done; \
libbfio>   for file in Makevars; do \
libbfio>     rm -f /nix/store/qadk5ca9m2csb0xq6pn1bbgg298cncqj-libbfio-20240414/share/gettext/po/$file; \
libbfio>   done; \
libbfio> else \
libbfio>   : ; \
libbfio> fi
libbfio> make[1]: Leaving directory '/build/source/po'
libbfio> Making install in manuals
libbfio> make[1]: Entering directory '/build/source/manuals'
libbfio> make[2]: Entering directory '/build/source/manuals'
libbfio> make[2]: Nothing to be done for 'install-exec-am'.
libbfio>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p '/nix/store/qadk5ca9m2csb0xq6pn1bbgg298cncqj-libbfio-20240414/share/man/man3'
libbfio>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644 libbfio.3 '/nix/store/qadk5ca9m2csb0xq6pn1bbgg298cncqj-libbfio-20240414/share/man/man3'
libbfio> make[2]: Leaving directory '/build/source/manuals'
libbfio> make[1]: Leaving directory '/build/source/manuals'
libbfio> Making install in tests
libbfio> make[1]: Entering directory '/build/source/tests'
libbfio> make[2]: Entering directory '/build/source/tests'
libbfio> make[2]: Nothing to be done for 'install-exec-am'.
libbfio> make[2]: Nothing to be done for 'install-data-am'.
libbfio> make[2]: Leaving directory '/build/source/tests'
libbfio> make[1]: Leaving directory '/build/source/tests'
libbfio> Making install in msvscpp
libbfio> make[1]: Entering directory '/build/source/msvscpp'
libbfio> make[2]: Entering directory '/build/source/msvscpp'
libbfio> make[2]: Nothing to be done for 'install-exec-am'.
libbfio> make[2]: Nothing to be done for 'install-data-am'.
libbfio> make[2]: Leaving directory '/build/source/msvscpp'
libbfio> make[1]: Leaving directory '/build/source/msvscpp'
libbfio> make[1]: Entering directory '/build/source'
libbfio> make[2]: Entering directory '/build/source'
libbfio> make[2]: Nothing to be done for 'install-exec-am'.
libbfio>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p '/nix/store/qadk5ca9m2csb0xq6pn1bbgg298cncqj-libbfio-20240414/lib/pkgconfig'
libbfio>  /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644 libbfio.pc '/nix/store/qadk5ca9m2csb0xq6pn1bbgg298cncqj-libbfio-20240414/lib/pkgconfig'
libbfio> make[2]: Leaving directory '/build/source'
libbfio> make[1]: Leaving directory '/build/source'
libbfio> Running phase: fixupPhase
libbfio> shrinking RPATHs of ELF executables and libraries in /nix/store/qadk5ca9m2csb0xq6pn1bbgg298cncqj-libbfio-20240414
libbfio> shrinking /nix/store/qadk5ca9m2csb0xq6pn1bbgg298cncqj-libbfio-20240414/lib/libbfio.so.1.0.0
libbfio> checking for references to /build/ in /nix/store/qadk5ca9m2csb0xq6pn1bbgg298cncqj-libbfio-20240414...
libbfio> gzipping man pages under /nix/store/qadk5ca9m2csb0xq6pn1bbgg298cncqj-libbfio-20240414/share/man/
libbfio> patching script interpreter paths in /nix/store/qadk5ca9m2csb0xq6pn1bbgg298cncqj-libbfio-20240414
libbfio> stripping (with command strip and flags -S -p) in  /nix/store/qadk5ca9m2csb0xq6pn1bbgg298cncqj-libbfio-20240414/lib
```
