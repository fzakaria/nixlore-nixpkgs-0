From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] oracle-instantclient: 21.10.0.0.0 -> 23.26.3.0.0, add update script
Date: Thu, 15 Oct 2026 13:03:33 +0000
Message-ID: <509869.r5533522885@nixpkgs.nixlore.dev>
In-Reply-To: <509869@nixpkgs.nixlore.dev>
References: <509869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509869#pullrequestreview-5533522885
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ran checks on Darwin, seems like there's an unrelated (to this PR) OracleDB duplicate path issue. But I believe that is an issue on `NixOS:master` as well so out of scope for this PR. LGTM!
```bash
> NIXPKGS_ALLOW_UNFREE=1 nix-build -A oracle-instantclient
/nix/store/xxdcb9ljfspv0dfa8lmyjh4bwmpm2glf-oracle-instantclient-23.26.2.0.0
```
```bash
> check() {
  local expected="$1"; shift
  local output; output="$(./result/bin/"$@" </dev/null 2>&1)"
  if grep -q "Library not loaded" <<<"$output"; then echo "FAIL  $*  (missing library)"
  elif grep -q "$expected" <<<"$output"; then echo "PASS  $*"
  else echo "FAIL  $*"; echo "$output" | head -5; fi
}
check 23.26.2.0.0 sqlplus -V
check 23.26.2.0.0 sqlplus64 -V
check 23.26.2.0.0 sqlldr
check 23.26.2.0.0 exp help=y
check 23.26.2.0.0 imp help=y
check 23.26.2.0.0 expdp help=y
check 23.26.2.0.0 impdp help=y
check 23.26.2.0.0 genezi -v
check 23.26.2.0.0 wrc
check "Invalid number of arguments" uidrvci
check "ORACLE_HOME environment variable not set" adrci -version
otool -l result/bin/sqlldr | grep -q -- "-lib/lib" && echo "PASS  rpath" || echo "FAIL  rpath"
PASS  sqlplus -V
PASS  sqlplus64 -V
PASS  sqlldr
PASS  exp help=y
PASS  imp help=y
PASS  expdp help=y
PASS  impdp help=y
PASS  genezi -v
PASS  wrc
PASS  uidrvci
PASS  adrci -version
PASS  rpath
```
```bash
> NIXPKGS_ALLOW_UNFREE=1 nix run nixpkgs#nixpkgs-review -- pr 509869 --no-shell --print-result               

================================================================================
PR #509869: oracle-instantclient: 21.10.0.0.0 -> 23.26.3.0.0, add update script
================================================================================
Author: karaolidis
Branch: karaolidis:oracle-instantclient/update -> NixOS:master
State: open

[...]

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 509869`
Commit: `7f2df57b6e3fd7d6ef8cb0594a2682f928f2be22`

---
### `aarch64-darwin`
<details>
  <summary>:x: 1 package failed to build:</summary>
  <ul>
    <li>perlPackages.DBDOracle (perl5Packages.DBDOracle)</li>
  </ul>
</details>
<details>
  <summary>:white_check_mark: 9 packages built:</summary>
  <ul>
    <li>php82Extensions.oci8</li>
    <li>php82Extensions.pdo_oci</li>
    <li>php83Extensions.oci8</li>
    <li>php83Extensions.pdo_oci</li>
    <li>phpExtensions.oci8 (php84Extensions.oci8)</li>
    <li>phpExtensions.pdo_oci (php84Extensions.pdo_oci)</li>
    <li>php85Extensions.oci8</li>
    <li>php85Extensions.pdo_oci</li>
    <li>php86Extensions.oci8</li>
  </ul>
</details>


---
<details>
<summary>perlPackages.DBDOracle</summary>
<pre>      |                         ^
/nix/store/ji7chjspdr4nxh0wys6n9klf13l9cxjb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/secure/_stdio.h:47:3: note: expanded from macro &#x27;sprintf&#x27;
   47 |   __builtin___sprintf_chk (str, 0, __darwin_obsz(str), __VA_ARGS__)
      |   ^
oci8.c:3964:5: warning: unused variable &#x27;imp_xxh&#x27; [-Wunused-variable]
 3964 |     D_imp_xxh(sth);
      |     ^~~~~~~~~~~~~~
/nix/store/wbqxpwcx08cjhvwh9abdjcpsgwfm34h3-perl5.42.3-DBI-1.653/lib/perl5/site_perl/5.42.3/darwin-thread-multi-2level/auto/DBI/DBIXS.h:378:32: note: expanded from macro &#x27;D_imp_xxh&#x27;
  378 | #define D_imp_xxh(h) D_impdata(imp_xxh, imp_xxh_t, h)
      |                                ^~~~~~~
5 warnings generated.
rm -f blib/arch/auto/DBD/Oracle/Oracle.bundle
LD_RUN_PATH=&quot;/nix/store/nl2408n3dg8jfflaqlkk0h2i2dv71w09-oracle-instantclient-23.26.2.0.0-lib/lib&quot; clang -Wl,-rpath,&quot;/nix/store/nl2408n3dg8jfflaqlkk0h2i2dv71w09-oracle-instantclient-23.26.2.0.0-lib/lib&quot; -bundle -undefined dynamic_lookup -mmacosx-version-min=14.0 -L/no-such-path/lib -fstack-protector-strong  Oracle.o dbdimp.o oci8.o  -o blib/arch/auto/DBD/Oracle/Oracle.bundle  \
   -L/nix/store/nl2408n3dg8jfflaqlkk0h2i2dv71w09-oracle-instantclient-23.26.2.0.0-lib/lib -Wl,-rpath,/nix/store/nl2408n3dg8jfflaqlkk0h2i2dv71w09-oracle-instantclient-23.26.2.0.0-lib/lib -lclntsh   \
  
chmod 755 blib/arch/auto/DBD/Oracle/Oracle.bundle
nmedit -R ./hints/macos_bundle.syms blib/arch/auto/DBD/Oracle/Oracle.bundle || true
/nix/store/f0b9dbw2gl596cm03pvdsss72381qhlp-bash-5.3p15/bin/bash: line 1: nmedit: command not found
Manifying 13 pod documents
error: install_name_tool: for: blib/arch/auto/DBD/Oracle/Oracle.bundle (for architecture arm64) option &quot;-add_rpath /nix/store/nl2408n3dg8jfflaqlkk0h2i2dv71w09-oracle-instantclient-23.26.2.0.0-lib/lib&quot; would duplicate path, file already has LC_RPATH for: /nix/store/nl2408n3dg8jfflaqlkk0h2i2dv71w09-oracle-instantclient-23.26.2.0.0-lib/lib</pre>
</details>

$ git worktree remove -f /Users/praybh/.cache/nixpkgs-review/pr-509869-3/nixpkgs
```

Reviewed-by: 81reap <81reap@users.noreply.github.com>
