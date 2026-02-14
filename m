From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Set pname and version for all packages exposed in `packages.json`
Date: Sat, 14 Feb 2026 14:57:45 +0000
Message-ID: <485742.c3902029317@nixpkgs.nixlore.dev>
In-Reply-To: <485742@nixpkgs.nixlore.dev>
References: <485742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485742#issuecomment-3902029317
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized, this also means packages from the same nixpkgs revision might not evaluate to the same derivation, depending on the source:
```shell
# rev=5ecf880eef26d63c93a7ae76697a2c9a2397491c
# git checkout $rev
HEAD ist jetzt bei 5ecf880eef26 swayrbar: 0.4.2 -> 0.5.0 (#478890)
# nix eval -f . python3Packages.pdm-backend.drvPath
"/nix/store/i5my9a02h14h688rq2c4kzp6hc1wbcfh-python3.13-pdm-backend-2.4.6.drv"
# nix eval -f https://github.com/NixOS/nixpkgs/archive/$rev.tar.gz python3Packages.pdm-backend.drvPath
"/nix/store/pvr1ap33649v2r817d35w9m0bnz89fag-python3.13-pdm-backend-2.4.6.drv"
# nix eval "github:NixOS/nixpkgs/$rev#python3Packages.pdm-backend.drvPath"
"/nix/store/hm77xkmzf39wiibw4dcavlcsqi9yla2k-python3.13-pdm-backend-2.4.6.drv"
```
  nix-diff /nix/store/i5my9a02h14h688rq2c4kzp6hc1wbcfh-python3.13-pdm-backend-2.4.6.drv /nix/store/pvr1ap33649v2r817d35w9m0bnz89fag-python3.13-pdm-backend-2.4.6.drv
```shell
% nix run 'nixpkgs#nix-diff' -- --line-oriented /nix/store/i5my9a02h14h688rq2c4kzp6hc1wbcfh-python3.13-pdm-backend-2.4.6.drv /nix/store/pvr1ap33649v2r817d35w9m0bnz89fag-python3.13-pdm-backend-2.4.6.drv
- /nix/store/i5my9a02h14h688rq2c4kzp6hc1wbcfh-python3.13-pdm-backend-2.4.6.drv:{out}
+ /nix/store/pvr1ap33649v2r817d35w9m0bnz89fag-python3.13-pdm-backend-2.4.6.drv:{out}
• The input derivation named `mercurial-7.1` differs
  - /nix/store/80a08ld7wf2xmvlwfpa2rx9smc4nwfxl-mercurial-7.1.drv:{out}
  + /nix/store/cbd27mzm1rgvfpm0xvximgallz9fwb3w-mercurial-7.1.drv:{out}
  • The input derivation named `cargo-1.92.0` differs
    - /nix/store/aj6pnj6l8fr9qp5w0arcrcw22n2717wg-cargo-1.92.0.drv:{out}
    + /nix/store/ljnr9fypq665ccw75q1kkfw6rzjvbsn7-cargo-1.92.0.drv:{out}
    • The input derivation named `auditable-cargo-bootstrap-1.92.0` differs
      - /nix/store/wr6p40qxc4qpxm71cl85zp9k7r6w96fb-auditable-cargo-bootstrap-1.92.0.drv:{out}
      + /nix/store/7b5y17wrbvf1m99w9d3mxdzr4h4qsn4r-auditable-cargo-bootstrap-1.92.0.drv:{out}
      • The input derivation named `cargo-auditable-bootstrap-0.7.2` differs
        - /nix/store/sdk1rymvrbnz8zq7gk33xzgalpwi33h3-cargo-auditable-bootstrap-0.7.2.drv:{out}
        + /nix/store/wwdnvsbv7f1v3hrq5krqrzvv0gfgq5b4-cargo-auditable-bootstrap-0.7.2.drv:{out}
        • The input derivation named `cargo-auditable-bootstrap-0.7.2-vendor` differs
          - /nix/store/c7j6nk874dcxiz9fm6v3jgxrfdmbv786-cargo-auditable-bootstrap-0.7.2-vendor.drv:{out}
          + /nix/store/vabiwwji0483rffh58m6kdw1zanc1ybi-cargo-auditable-bootstrap-0.7.2-vendor.drv:{out}
          • The input derivation named `cargo-auditable-bootstrap-0.7.2-vendor-staging` differs
            - /nix/store/a0cjh2q9gxw6chx47zwms47yyymr66py-cargo-auditable-bootstrap-0.7.2-vendor-staging.drv:{out}
            + /nix/store/6c9lfcfxnjh31qx62xy5p2sm4bc3x3yc-cargo-auditable-bootstrap-0.7.2-vendor-staging.drv:{out}
            • The set of input derivation names do not match:
                - nix-prefetch-git-26.05.git.b29221c8982
                + nix-prefetch-git-26.05pre-git
            • The environments do not match:
                nativeBuildInputs=''
                - /nix/store/ngr5wcnamzmmwjfqssasqn7gsb317w32-fetch-cargo-vendor-util /nix/store/0fcmv6kr1qw5h2ahd95yjfcal427676j-nss-cacert-3.119.1 /nix/store/k6zddrqp2mvy899zacs9v90ck6c9ksns-nix-prefetch-git-26.05.git.b29221c8982
                + /nix/store/ngr5wcnamzmmwjfqssasqn7gsb317w32-fetch-cargo-vendor-util /nix/store/0fcmv6kr1qw5h2ahd95yjfcal427676j-nss-cacert-3.119.1 /nix/store/91gshzv8hsp2k707by9kdp4xcnwx8590-nix-prefetch-git-26.05pre-git
            ''
          • Skipping environment comparison
        • Skipping environment comparison
      • Skipping environment comparison
    • Skipping environment comparison
  • The input derivation named `mercurial-7.1-vendor` differs
    - /nix/store/chywsc2bglgqm4w5q8rzyrfnrxxyizai-mercurial-7.1-vendor.drv:{out}
    + /nix/store/yhl7qxrcmyr5fyzxp8k47x9ym56bjqc5-mercurial-7.1-vendor.drv:{out}
    • The input derivation named `mercurial-7.1-vendor-staging` differs
      - /nix/store/d7d6d0qllj7k44n7zmf3vymdlbhnq9c3-mercurial-7.1-vendor-staging.drv:{out}
      + /nix/store/hn19k8486ql58isxf2i9n5k4z2khj0n3-mercurial-7.1-vendor-staging.drv:{out}
      • The set of input derivation names do not match:
          - nix-prefetch-git-26.05.git.b29221c8982
          + nix-prefetch-git-26.05pre-git
      • The environments do not match:
          nativeBuildInputs=''
          -/nix/store/ngr5wcnamzmmwjfqssasqn7gsb317w32-fetch-cargo-vendor-util /nix/store/0fcmv6kr1qw5h2ahd95yjfcal427676j-nss-cacert-3.119.1 /nix/store/k6zddrqp2mvy899zacs9v90ck6c9ksns-nix-prefetch-git-26.05.git.b29221c8982
          +/nix/store/ngr5wcnamzmmwjfqssasqn7gsb317w32-fetch-cargo-vendor-util /nix/store/0fcmv6kr1qw5h2ahd95yjfcal427676j-nss-cacert-3.119.1 /nix/store/91gshzv8hsp2k707by9kdp4xcnwx8590-nix-prefetch-git-26.05pre-git
      ''
    • Input derivations differ but have already been compared
        cargo-1.92.0
    • Skipping environment comparison
  • Skipping environment comparison
• Skipping environment comparison
```
  nix-diff /nix/store/i5my9a02h14h688rq2c4kzp6hc1wbcfh-python3.13-pdm-backend-2.4.6.drv /nix/store/hm77xkmzf39wiibw4dcavlcsqi9yla2k-python3.13-pdm-backend-2.4.6.drv
```shell
% nix run 'nixpkgs#nix-diff' -- --line-oriented /nix/store/i5my9a02h14h688rq2c4kzp6hc1wbcfh-python3.13-pdm-backend-2.4.6.drv /nix/store/hm77xkmzf39wiibw4dcavlcsqi9yla2k-python3.13-pdm-backend-2.4.6.drv
- /nix/store/i5my9a02h14h688rq2c4kzp6hc1wbcfh-python3.13-pdm-backend-2.4.6.drv:{out}
+ /nix/store/hm77xkmzf39wiibw4dcavlcsqi9yla2k-python3.13-pdm-backend-2.4.6.drv:{out}
• The input derivation named `mercurial-7.1` differs
  - /nix/store/80a08ld7wf2xmvlwfpa2rx9smc4nwfxl-mercurial-7.1.drv:{out}
  + /nix/store/w65ya76cmrp0kyp4wy39f7diplhx07n5-mercurial-7.1.drv:{out}
  • The input derivation named `cargo-1.92.0` differs
    - /nix/store/aj6pnj6l8fr9qp5w0arcrcw22n2717wg-cargo-1.92.0.drv:{out}
    + /nix/store/02qg6hvy997vj1m65wk5r5x1jjcw1pcq-cargo-1.92.0.drv:{out}
    • The input derivation named `auditable-cargo-bootstrap-1.92.0` differs
      - /nix/store/wr6p40qxc4qpxm71cl85zp9k7r6w96fb-auditable-cargo-bootstrap-1.92.0.drv:{out}
      + /nix/store/lpc9lwbawlg5l3f7679rif8yr9aq3610-auditable-cargo-bootstrap-1.92.0.drv:{out}
      • The input derivation named `cargo-auditable-bootstrap-0.7.2` differs
        - /nix/store/sdk1rymvrbnz8zq7gk33xzgalpwi33h3-cargo-auditable-bootstrap-0.7.2.drv:{out}
        + /nix/store/9jg5s4yrdi6ps3mbd04zwyvp4jppbcba-cargo-auditable-bootstrap-0.7.2.drv:{out}
        • The input derivation named `cargo-auditable-bootstrap-0.7.2-vendor` differs
          - /nix/store/c7j6nk874dcxiz9fm6v3jgxrfdmbv786-cargo-auditable-bootstrap-0.7.2-vendor.drv:{out}
          + /nix/store/6d5a9dyxxb28z7s9633qrsc1647nwgfm-cargo-auditable-bootstrap-0.7.2-vendor.drv:{out}
          • The input derivation named `cargo-auditable-bootstrap-0.7.2-vendor-staging` differs
            - /nix/store/a0cjh2q9gxw6chx47zwms47yyymr66py-cargo-auditable-bootstrap-0.7.2-vendor-staging.drv:{out}
            + /nix/store/hfk9qw0nmlnld17qy3ag9wrk42c9jmrc-cargo-auditable-bootstrap-0.7.2-vendor-staging.drv:{out}
            • The set of input derivation names do not match:
                - nix-prefetch-git-26.05.git.b29221c8982
                + nix-prefetch-git-26.05.20260214.5ecf880
            • The environments do not match:
                nativeBuildInputs=''
                - /nix/store/ngr5wcnamzmmwjfqssasqn7gsb317w32-fetch-cargo-vendor-util /nix/store/0fcmv6kr1qw5h2ahd95yjfcal427676j-nss-cacert-3.119.1 /nix/store/k6zddrqp2mvy899zacs9v90ck6c9ksns-nix-prefetch-git-26.05.git.b29221c8982
                + /nix/store/ngr5wcnamzmmwjfqssasqn7gsb317w32-fetch-cargo-vendor-util /nix/store/0fcmv6kr1qw5h2ahd95yjfcal427676j-nss-cacert-3.119.1 /nix/store/hihkw3ranw1qkc0q9axdnx6srmc42x4p-nix-prefetch-git-26.05.20260214.5ecf880
            ''
          • Skipping environment comparison
        • Skipping environment comparison
      • Skipping environment comparison
    • Skipping environment comparison
  • The input derivation named `mercurial-7.1-vendor` differs
    - /nix/store/chywsc2bglgqm4w5q8rzyrfnrxxyizai-mercurial-7.1-vendor.drv:{out}
    + /nix/store/7lssg6by0n9clyz34d6wlphm77zvl1l3-mercurial-7.1-vendor.drv:{out}
    • The input derivation named `mercurial-7.1-vendor-staging` differs
      - /nix/store/d7d6d0qllj7k44n7zmf3vymdlbhnq9c3-mercurial-7.1-vendor-staging.drv:{out}
      + /nix/store/3c3xn52fk6zfgp1qbhhrn6xm7jbf74l6-mercurial-7.1-vendor-staging.drv:{out}
      • The set of input derivation names do not match:
          - nix-prefetch-git-26.05.git.b29221c8982
          + nix-prefetch-git-26.05.20260214.5ecf880
      • The environments do not match:
          nativeBuildInputs=''
          - /nix/store/ngr5wcnamzmmwjfqssasqn7gsb317w32-fetch-cargo-vendor-util /nix/store/0fcmv6kr1qw5h2ahd95yjfcal427676j-nss-cacert-3.119.1 /nix/store/k6zddrqp2mvy899zacs9v90ck6c9ksns-nix-prefetch-git-26.05.git.b29221c8982
          + /nix/store/ngr5wcnamzmmwjfqssasqn7gsb317w32-fetch-cargo-vendor-util /nix/store/0fcmv6kr1qw5h2ahd95yjfcal427676j-nss-cacert-3.119.1 /nix/store/hihkw3ranw1qkc0q9axdnx6srmc42x4p-nix-prefetch-git-26.05.20260214.5ecf880
      ''
    • Input derivations differ but have already been compared
        cargo-1.92.0
    • Skipping environment comparison
  • Skipping environment comparison
• Skipping environment comparison
```
