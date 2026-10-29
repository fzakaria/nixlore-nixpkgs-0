From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: follow some GitHub redirects for fetchFromGitHub
Date: Thu, 29 Oct 2026 19:28:58 +0000
Message-ID: <580644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580644
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR updates `fetchFromGitHub` calls and corresponding `github.com/<owner>/<repo>` links in the same location to point directly to canonical repositories instead of redirecting URLs.

**Motivation:**
This avoids silent failures if upstream redirects ever change or disappear, and improves reliability and reproducibility of fetches.

**How:**
Changes were generated using [this script](https://git.kybe.xyz/2kybe3/nixpkgs-github-redirect).

**How to verify:**
You can verify that all modified package sources still build using the following script with a `changed.txt` file containing the changed package list and ./nixpkgs available.

  Verify script
```bash
#!/usr/bin/env nix-shell
#!nix-shell -i bash -p parallel

set -u

out="result.txt"
jobs=8

: > "$out"
export out

build_pkg() {
    local pkg="$1"
    local tmp status

    tmp=$(mktemp)
    printf '== %s ==\n' "$pkg" > "$tmp"

    if nix build "./nixpkgs#$pkg.src" --rebuild --no-link --print-out-paths >> "$tmp" 2>&1; then
        status=0
        printf 'STATUS: success\n' >> "$tmp"
    else
        status=$?
        printf 'STATUS: failed (exit %s)\n' "$status" >> "$tmp"
    fi

    printf '\n' >> "$tmp"

    cat "$tmp"
 
    flock "$out" bash -c 'cat "$1" >> "$2"' _ "$tmp" "$out"
    rm -f "$tmp"

    return 0
}

export -f build_pkg

parallel -j "$jobs" --line-buffer build_pkg :::: ./changed.txt

```
  Verify script logs
`bend` failed because it's source is unreachable, like it is already in the current nixpkgs.
```
== autopen ==
checking outputs of '/nix/store/0q8b1rc2sl2iip4dq4nr84ykks9x166p-source.drv'...
/nix/store/zxm1ym5q16rcnimbj3msbscmf7hv0ag4-source
STATUS: success

== bazel-buildtools ==
checking outputs of '/nix/store/zl68bddqs6y50v36wj8bh83vnl8qcrai-source.drv'...
/nix/store/dabz1913h0pardclpx9w4v6c3hnk95h6-source
STATUS: success

== aube ==
checking outputs of '/nix/store/xn8k0fxpv2flvnpn7gvqb0y6chgmr0ql-source.drv'...
/nix/store/8pgx1libdn41iydbl5mx61wb8ckg1a25-source
STATUS: success

== boat-cli ==
checking outputs of '/nix/store/zggm2jsflknm4wc42j52hvifs8r9p0f3-source.drv'...
/nix/store/w0fccqsmlgq0b1pzqw40hlqlksw19l6g-source
STATUS: success

== bpfilter ==
checking outputs of '/nix/store/my1vdb1l3bf8xl87k780iqjflzzcfwqy-source.drv'...
/nix/store/kxcx78id1k95gmv1xarsq4zv1mwc0gnm-source
STATUS: success

== cambia ==
checking outputs of '/nix/store/nsm9yci8zczqyxfzsjsp210vwx4nb4zs-source.drv'...
/nix/store/30xwwdgy67gssch6p6af6dacdyiwh9hz-source
STATUS: success

== budget-tracker-tui ==
checking outputs of '/nix/store/4fr1i859aznhbzzpap7srg44vg3k9xww-source.drv'...
/nix/store/6slr0nm7d0fhb7chj8hs4g1j7pwm8cza-source
STATUS: success

== bend ==
checking outputs of '/nix/store/ndvwiz7zdxa061r2vn9cd41nq0kgbzhr-source.drv'...
error: Cannot build '/nix/store/ndvwiz7zdxa061r2vn9cd41nq0kgbzhr-source.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/qf6phv59ly1chfmz7qxzyqfym16j90ca-source
       Last 25 log lines:
       > Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.
       >
       >   0      0   0      0   0      0      0      0                              0
       >   0      0   0      0   0      0      0      0                              0
       >   0      0   0      0   0      0      0      0                              0
       >
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.
       >
       >   0      0   0      0   0      0      0      0                              0
       >   0      0   0      0   0      0      0      0                              0
       >   0      0   0      0   0      0      0      0                              0
       >
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.
       >
       >   0      0   0      0   0      0      0      0                              0
       >   0      0   0      0   0      0      0      0                              0
       >   0      0   0      0   0      0      0      0                              0
       >
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
       For full logs, run:
         nix log /nix/store/ndvwiz7zdxa061r2vn9cd41nq0kgbzhr-source.drv
STATUS: failed (exit 1)

== autodock-vina ==
checking outputs of '/nix/store/g2daqc108pj0i3wig1dng7wigpyj44x0-source.drv'...
/nix/store/nbrbjx75b94cnkxsi6gk1ncwrlcp58q9-source
STATUS: success

== biblioteca ==
checking outputs of '/nix/store/pcrnpawbi42zkj7rfxcfffw3jhw2l6r3-source.drv'...
/nix/store/gzcx9cazv4w8bb61a2j51bd0mm0l8sm8-source
STATUS: success

== cgt-calc ==
checking outputs of '/nix/store/pg11vr5qs570pq3g5pqphlxsvhk9ljw2-source.drv'...
/nix/store/xf1v660b4w4kv0sk1qhwx5lx9gapacgz-source
STATUS: success

== chainsaw ==
checking outputs of '/nix/store/xss19zpr81xfn89rasakbwqn3v76hcr8-source.drv'...
/nix/store/ach9blmb98i0cra7chf414scpqhfvlxf-source
STATUS: success

== clash-rs ==
checking outputs of '/nix/store/k8ih8qlkzwda28mbyrbmfdsmh8mggjzw-source.drv'...
/nix/store/gb6k7wx0nqk611lxzsk4n1br7w6zgbhv-source
STATUS: success

== coc-toml ==
checking outputs of '/nix/store/92fnlqahzly8iz4svw4500n6lgdcgkkd-source.drv'...
/nix/store/67gs8icbhwq6jrbc6qj1sw8a9yk3xprc-source
STATUS: success

== cosmic-ext-calculator ==
checking outputs of '/nix/store/pz5gwpgkqf1zi9vysh59hnrfafhriswn-source.drv'...
/nix/store/2x1sg7rnrg9qgd8yhjypgxplf2p4w4dl-source
STATUS: success

== cosmic-ext-applet-minimon ==
checking outputs of '/nix/store/2rwkbf2r51x1j0j4y59qavn834qhr502-source.drv'...
/nix/store/92mhhqrfvi4j4lw8d0vcdblfc12l0a3n-source
STATUS: success

== cosmic-ext-tweaks ==
checking outputs of '/nix/store/h6ql0g6jk933hx2pb2hbsiqrvkjlisl8-source.drv'...
/nix/store/x086dli0iy9lm7r8yflh56qznsw4zxcp-source
STATUS: success

== cvehound ==
checking outputs of '/nix/store/slki8wl3bvni6awyadyawdjl5g41l4ii-source.drv'...
/nix/store/lchzk4jcccqx8xqc86pr8zwsj0l3hlyy-source
STATUS: success

== datamodel-code-generator ==
/nix/store/pabf5sn3mix4cr6cb42c29qhq9w7zzmi-source
STATUS: success

== cuda-oxide ==
checking outputs of '/nix/store/xxqvb8j4xl3fm1wgybv479vrg0kshvh2-source.drv'...
/nix/store/bbi1f3l36132w4wf3ahrlc1fl9mzb3d7-source
STATUS: success

== dbt ==
checking outputs of '/nix/store/j18625rrlm6m7w75ginhf462m8w74m8k-source.drv'...
/nix/store/mjxpl52g4zzb0mcg9x4lyw5q66imih4l-source
STATUS: success

== dsda-launcher ==
checking outputs of '/nix/store/mv8v32lw8bcgchq0mih15awhfxn6qwjb-source.drv'...
/nix/store/cc8lwiz62c6kxbw3r7j3nvgha20wwa3n-source
STATUS: success

== fb303 ==
checking outputs of '/nix/store/mavkp4ri4mrhxh7agjncw2g82dxs4699-source.drv'...
/nix/store/3x2d8p6rfq8kvn0ikn5nxwh43q2zblaa-source
STATUS: success

== fpp ==checking outputs of '/nix/store/xpgh10b5d1cfp500pfw15zlncyskz5c9-source.drv'...
/nix/store/3q6zzhf9nm20jdzwm9d9rvq0g1nqd667-source
STATUS: success

== folly ==
checking outputs of '/nix/store/x2ar7mhxgjynacwh4n74jccz4x4nxjs5-source.drv'...
/nix/store/icf0vxjq6qjk53g66hciid3wd975mqll-source
STATUS: success

== fvm ==
checking outputs of '/nix/store/5jrqpbvsbz63zvm1y1zdnc2hsrj6p82l-source.drv'...
/nix/store/0n0xxarzfx25zdchf47qxvi2q3p1issb-source
STATUS: success

== gh-review-conductor ==
checking outputs of '/nix/store/bzmdhsqm00nmgfjg96q24wxb01h2g3dr-source.drv'...
/nix/store/rlhd1gqy0gk5d065f44jf3psw4kgav7p-source
STATUS: success

== freedv ==
checking outputs of '/nix/store/5zvfj64csqay9w3acr0rb03arr0hj98q-source.drv'...
/nix/store/mwbrnqba3vq4bi20mp4iyxrl11g9dwfl-source
STATUS: success

== git-pr ==
checking outputs of '/nix/store/pnm1mycfdmdqvzndkm6q9wj4vsgjx2w5-source.drv'...
/nix/store/2622x7s8yxlig243ymxzsyi7pgvd88qh-source
STATUS: success

== gmap ==
checking outputs of '/nix/store/jnv9121yabqm0ayrwzmpa8q9mh3h3z3w-source.drv'...
/nix/store/sjf6qk7pa9l3bkzwxpn6blyhz6bhz0yd-source
STATUS: success

== hawkeye ==
checking outputs of '/nix/store/1ipwrspbhs4g85zkij6bqalg9gpqbdfy-source.drv'...
/nix/store/zr3wn6z733hbifxrmhqdzlcpf7lpa2gn-source
STATUS: success

== flow ==
checking outputs of '/nix/store/150y2hjfh0z71mgx7zzjr24lybhmm868-source.drv'...
/nix/store/wkszqsqik5vnq21jsd78cwiypazfbqdn-source
STATUS: success

== fbthrift ==
checking outputs of '/nix/store/18kikz7g9kknlzw35cmqp90ybx00jxzw-source.drv'...
/nix/store/lkshc9308gl67i7fd9nmdj7j55wa9lxy-source
STATUS: success

== hstr ==
checking outputs of '/nix/store/xa8zh9xf2dwhmhwqd4i36c6z6hpg8ksi-source.drv'...
/nix/store/c2cbv94jwh1924q5k2gnjhgq1mcvyp4i-source
STATUS: success

== hysteria ==
checking outputs of '/nix/store/a9z0vihif557xmrlg6a9gkz4433clry5-source.drv'...
/nix/store/3dzxskrcym4xfr3klviv9xcg4l0g6fq7-source
STATUS: success

== kanban ==
checking outputs of '/nix/store/vaxzzbqv93s18ywfj8p27mcl0zjc86nb-source.drv'...
/nix/store/sfnqabn436wg0gbw9f2m06mc6qb2sp65-source
STATUS: success

== krillinai ==
checking outputs of '/nix/store/hsk52vnpj6by0qsn8ahrx9phz85id5cq-source.drv'...
/nix/store/ws8fhrb9mwafv6ap126aglz7n7dbp9zr-source
STATUS: success

== kulala-fmt ==
checking outputs of '/nix/store/cwyqsqph7xnzghz2k9ffc5q1cdbvr995-source.drv'...
/nix/store/bfzq3386acbr98s86pr3kipdz6lwhjq4-source
STATUS: success

== goldboot ==checking outputs of '/nix/store/6ap7iq37x5zia0f1ib8k8axbm9pbf8ll-source.drv'...
/nix/store/8r583nhspwkp6bsl50z84r0nmiw5h5n3-source
STATUS: success

== hanko ==
checking outputs of '/nix/store/0ksbzy31j6c1af12f13py3wg1w7z4cjz-source.drv'...
/nix/store/k323rcjvw1q01pn3r05ggpf9h5g788pl-source
STATUS: success

== kurve ==
checking outputs of '/nix/store/d6k3gb1xs9941ispspyr5jycpc280rah-source.drv'...
/nix/store/769aj5z1l44y2fnmiill494yp39jdj3v-source
STATUS: success

== libcdio ==
checking outputs of '/nix/store/y0klpqnk0zj18jpk505y7wccyg6r4p73-source.drv'...
/nix/store/ja74cx0jaygifsyqj2j009xa2i1fkspn-source
STATUS: success

== mnxdom ==
/nix/store/4j4s54cymwxb1daj4xd7gn2ih739ahw7-source
STATUS: success

== infer ==
checking outputs of '/nix/store/01kxwwi3xqxx6p6k67vfx3qd7h988004-source.drv'...
/nix/store/v0w38gjzmdwj7mx9i3qxrh8q68s3kn9f-source
STATUS: success

== mvfst ==
checking outputs of '/nix/store/ngim1jcnnchxa1zinldjw9gfqn6prdcd-source.drv'...
/nix/store/8y5qqyj290kn1fbdpdd3p3fcnbyrh1ai-source
STATUS: success

== nix-your-shell ==
checking outputs of '/nix/store/q8kmp415zbmr3sbjvrdncsjl87abhqb1-source.drv'...
/nix/store/vfig634alkv1my6lgdwk008bh6nivbj5-source
STATUS: success

== opensplat ==
checking outputs of '/nix/store/zx89r8ywkcgzgq02synj9j2mh6lyj5yf-source.drv'...
/nix/store/n5n7gm23qk100wnl9bh8xklbyrz4kwfw-source
STATUS: success

== librechat ==
checking outputs of '/nix/store/kl32g5da3k58wkas46y8q7y9d69idm1i-source.drv'...
/nix/store/s9626h36n4izi2gnn4f00wz15cygd7fw-source
STATUS: success

== pqcscan ==
checking outputs of '/nix/store/gsp7710xzsr0wrivpjkfz5smd78rzbg3-source.drv'...
/nix/store/bzgczs70f3a1kfx3bzi44sv8v838ybni-source
STATUS: success

== novelwriter ==
checking outputs of '/nix/store/aiypndbchwkdgn24nqc61sgw40czvxnz-source.drv'...
/nix/store/rryjrpkh6l09jlmkzqcz4hpfxybq43yz-source
STATUS: success

== procdump ==
/nix/store/1l2j487wwbnqn6rl47vqxvv3v534jdws-source
STATUS: success

== pshs ==
checking outputs of '/nix/store/ldj5116rzignxrhcfnnpc1pkf8047r39-source.drv'...
/nix/store/0djq9z6iqas7nzyk3wzxqd7fb1481m7x-source
STATUS: success

== prisma ==
checking outputs of '/nix/store/6qw7wxkqjyzh09rvb7yb9nvd69s6wp89-source.drv'...
/nix/store/rqsw755325609vd34jrmcqaaqf3g40cx-source
STATUS: success

== prisma_6 ==
checking outputs of '/nix/store/y8q4a4agb7kfqkwvnnzxw3yn26grhydk-source.drv'...
/nix/store/hacbrbs1lyb2glnzk6dz89icqgv56lkv-source
STATUS: success

== pyrra ==
checking outputs of '/nix/store/h2r7lsmdfdlmxhi7537qw7bdfxg2c2dg-source.drv'...
/nix/store/ifh4f5yfkzjd0glqn3iaxzg427y6axca-source
STATUS: success

== rclone-ui ==
checking outputs of '/nix/store/dhxp82n04znrih20ybmccziam7sjp388-source.drv'...
/nix/store/p0z0kpdabqpmvjhw941xsf1rms3ixkxl-source
STATUS: success

== revive ==
checking outputs of '/nix/store/s0bmjmlwkxrvpcynrlwrql3p17nfwl72-source.drv'...
/nix/store/751a4sppzh1jhgriclzwr2izbmy9674a-source
STATUS: success

== leo-lang ==
checking outputs of '/nix/store/5w5wwh9jzlr71qgyv9f01kknayqckrhm-source.drv'...
/nix/store/3arh6mm6ndc597zilr4hsjiypb035pnl-source
STATUS: success

== rke ==
checking outputs of '/nix/store/jgcq7gg8psqflwwsg92llxmd55q25pqp-source.drv'...
/nix/store/yn02xdvfzjg5wdi3s1kl05vsy5gg0256-source
STATUS: success

== _2ship2harkinian ==
checking outputs of '/nix/store/671fw2f3zjgf3xy4nvrp63lbpkiqrnj8-source.drv'...
/nix/store/jq1bhlyhawmbnmhmfbzkhwidcai342a7-source
STATUS: success

== pyrefly ==
checking outputs of '/nix/store/51kxkfjvrjfa0dzcr7gmilw458p3pihk-source.drv'...
/nix/store/g281dh7rpx82042902pddr9b4j95pnif-source
STATUS: success

== rocksdb ==
checking outputs of '/nix/store/rzxm2c0c9z2yqqjf5qikgmcg8rad94qw-source.drv'...
/nix/store/4dlhf3gdw7cwfgrzni7hrkx204m74zjf-source
STATUS: success

== rocksdb_6_23 ==
checking outputs of '/nix/store/9xfrpgf7xpkwkkp719zfnfd7syv0kjkj-source.drv'...
/nix/store/8cc1vy88103bvr0655z8ci4hmydp2rmg-source
STATUS: success

== sandbox-runtime ==
checking outputs of '/nix/store/lw3gq10c9m57gb8qyizvk2gzh5lxxgp3-source.drv'...
/nix/store/k9m0w3p83idjxirq2ypja51pfqrvz4gp-source
STATUS: success

== sable ==
checking outputs of '/nix/store/5bcvkpf35z1k48cig88a1gl4gfhwsw7a-source.drv'...
/nix/store/vb2hfg8smgfldlvnwf274s8gy1ibq2lk-source
STATUS: success

== snarkos ==
checking outputs of '/nix/store/gdyxgkzb7hypmb0lhnsd6vx6kb2lv7fm-source.drv'...
/nix/store/0ig5rvjsfwncp082v9bwvyck8xqnxyak-source
STATUS: success

== super ==v6/06eb100055a47a4ac921444613882557168576479bf994c30fb5f846017d2b27.sqlite' is busy
checking outputs of '/nix/store/9hyi06jjzd1inp3xq41d65killb8iq7x-source.drv'...
/nix/store/7vqr789h8iksk50bnab2c5v4c7x7cisl-source
STATUS: success

== tasks ==
checking outputs of '/nix/store/lb2wskilvgvjn82k3gx5ncyk8sk00xvp-source.drv'...
/nix/store/x8mi0j763wa34l1i7k53h28s4zkad92w-source
STATUS: success

== tcping-rs ==
checking outputs of '/nix/store/47qc60hmzjhiybllllzfsw4g9q7x5rm1-source.drv'...
/nix/store/bs5llg53ll613y07n8bif4vm4lg77hnz-source
STATUS: success

== transmission-rss ==
checking outputs of '/nix/store/0giyxiwj68px8kg40g2q31vg8gvpfmxf-source.drv'...
/nix/store/z61579g8gnq25495xg5i2ryl1lsc6b78-source
STATUS: success

== sapling ==
checking outputs of '/nix/store/y0a8k5j00gz9g8ls74fzsv0b1gyy9aih-source.drv'...
/nix/store/7h1gv02kz3v7f0f0s62wn2lfyxdy89yr-source
STATUS: success

== trealla ==
checking outputs of '/nix/store/d7gpa05w1x5am05zwiccqdn0dlh2h2vf-source.drv'...
/nix/store/xawdzjpvf9qcm91wy1j4s99gzhscjw5b-source
STATUS: success

== ucode ==
checking outputs of '/nix/store/28vzmf6wfmpc6c9xx33lqdk6m1jwwjsf-source.drv'...
/nix/store/ik1j1366l8wldq33c5gi5hz363azhnhc-source
STATUS: success

== trigger-control ==
checking outputs of '/nix/store/fq9wkp12spnqdxyj1l75xvc6wjym139f-source.drv'...
/nix/store/rns1xph0lzbh9cm1hmcmjnbi7bxzqdja-source
STATUS: success

== vimcats ==
checking outputs of '/nix/store/b5hhbavmk0mcp2fv3771rriyicdq07v3-source.drv'...
/nix/store/1iyqakhyhx0wzfhq1kiidkxk7i94pdn6-source
STATUS: success

== usort ==
checking outputs of '/nix/store/ph4vajq8mc1zmpq845dcwdaa8046q76j-source.drv'...
/nix/store/z7wariprfizsnhrcvdgdq9m6psjsvjwf-source
STATUS: success

== chiaki-ng ==
checking outputs of '/nix/store/g7jf44m05i2r9f5lql5fs20jmvvxw10q-source.drv'...
/nix/store/2nzsjxr4hw1vpp5syqsg3vy461zxjrls-source
STATUS: success

== wangle ==
checking outputs of '/nix/store/j143lk15mzhi62p1shx27a3iw84l7yvf-source.drv'...
/nix/store/fmdnhcngwkx6180w4jns7wiqqgha3j8n-source
STATUS: success

== watchman ==
checking outputs of '/nix/store/v1k5mrsxqppcpd5dicavckwl7k9lh3m6-source.drv'...
/nix/store/20h322pasacrrsqgbinikqrpbi8mczgw-source
STATUS: success

== wfa2-lib ==
checking outputs of '/nix/store/6153ygfgfmxg12zfdjv9dkyma1yc4pcg-source.drv'...
/nix/store/myx741gscwi9gmbvzqdasl0vvsyhzixv-source
STATUS: success

== wdt ==
checking outputs of '/nix/store/rbvrcvvfjh9kn0lhs791np1mab01innq-source.drv'...
/nix/store/m1smgk5757qyfpb8xzzdazj80r8b57jq-source
STATUS: success

== winboat ==
checking outputs of '/nix/store/05wbi9marz7nhrkj591sa9jgvb037mf8-source.drv'...
/nix/store/4q70i9r212jykkbqx28dmdjmpg4a13ls-source
STATUS: success

== wl-screenrec ==
checking outputs of '/nix/store/5py14dw7s60489qsppixqxdfjnsmbvsg-source.drv'...
/nix/store/xznfrbd3cz2nvr0zs6fxldpgbxc5858v-source
STATUS: success

== workset ==
checking outputs of '/nix/store/i4pl3ib4jvsdd84azscw65ffrnr6lr91-source.drv'...
/nix/store/jmddj6wgrllzmd1lc8ck167gsaxwjdz9-source
STATUS: success

== wprecon ==
checking outputs of '/nix/store/ivsxmv2illvsbwsy9r3v7gvh0nry4fpr-source.drv'...
/nix/store/zjjnc1lnmzwfw8qshqdsfa5rwlpyfi10-source
STATUS: success

== zstd ==
checking outputs of '/nix/store/wy4jz3hyryaixi66ml7qhr6a6si41xwa-source.drv'...
/nix/store/w0fyq7vdpja3yawg943an3zr644cqx1v-source
STATUS: success

== naja ==
error (ignored): SQLite database '/home/kybe/.cache/nix/eval-cache-v6/06eb100055a47a4ac921444613882557168576479bf994c30fb5f846017d2b27.sqlite' is busy
checking outputs of '/nix/store/dlkn3qghhnr86lny655xc67321x147m1-source.drv'...
/nix/store/0r8ps94q3sza5shspsmg5vl0jsj4r4wb-source
STATUS: success

```
  Changed Packages
```
_2ship2harkinian
aube
autodock-vina
autopen
bazel-buildtools
bend
biblioteca
boat-cli
bpfilter
budget-tracker-tui
cambia
chainsaw
cgt-calc
chiaki-ng
clash-rs
coc-toml
cosmic-ext-applet-minimon
cosmic-ext-calculator
cosmic-ext-tweaks
cuda-oxide
cvehound
datamodel-code-generator
dbt
dsda-launcher
fb303
fbthrift
flow
folly
fpp
freedv
fvm
gh-review-conductor
git-pr
gmap
goldboot
hanko
hawkeye
hstr
hysteria
infer
kanban
krillinai
kulala-fmt
kurve
leo-lang
libcdio
librechat
mnxdom
mvfst
naja
nix-your-shell
novelwriter
opensplat
pqcscan
prisma
prisma_6
procdump
pshs
pyrefly
pyrra
rclone-ui
revive
rke
rocksdb
rocksdb_6_23
sandbox-runtime
sable
sapling
snarkos
super
tasks
tcping-rs
transmission-rss
trealla
trigger-control
ucode
usort
vimcats
wangle
watchman
wdt
wfa2-lib
winboat
workset
wl-screenrec
wprecon
zstd
```
## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/580644
base-commit: 46e29d6dc8cf8afc43773fcfb8b8d21c682fb362
