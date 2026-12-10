From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] nginxStable: 1.30.8 -> 1.30.9, nginxMainline: 1.31.10 -> 1.31.11
Date: Thu, 10 Dec 2026 00:11:44 +0000
Message-ID: <600070.r6271551149@nixpkgs.nixlore.dev>
In-Reply-To: <600070@nixpkgs.nixlore.dev>
References: <600070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600070#pullrequestreview-6271551149
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Cherry picked the two commits onto nixos-26.11-small (to avoid building firefox) and this builds and the tests are running.

Builds and tests are running

Shell Output
```bash
$ git reset --hard upstream/nixos-26.11-small 
HEAD is now at 2b6310dac032 [Backport release-26.11] policyserv: init at 1.8.1; policyserv-setup-bot: init at 0.0.8 (#599908)

$ git cherry-pick c367806bd94dc55944bb90359aa592f459b2b741 6dd7e2ef8176a097e0c050b4fa41bac3a2f84200
[backport-599910-to-release-26.11 d266e28d080d] nginxStable: 1.30.8 -> 1.30.9
 Author: Leona Maroni <dev@leona.is>
 Date: Wed Dec 9 17:26:06 2026 +0100
 1 file changed, 2 insertions(+), 2 deletions(-)
[backport-599910-to-release-26.11 171e99800e65] nginxMainline: 1.31.10 -> 1.31.11
 Author: Leona Maroni <dev@leona.is>
 Date: Wed Dec 9 17:28:06 2026 +0100
 1 file changed, 2 insertions(+), 2 deletions(-)

$ git lg upstream/nixos-26.11-small~1...HEAD --first-parent 
171e99800e65  2026-12-09 Leona Maroni       (HEAD -> backport-599910-to-release-26.11) nginxMainline: 1.31.10 -> 1.31.11
d266e28d080d  2026-12-09 Leona Maroni       nginxStable: 1.30.8 -> 1.30.9
2b6310dac032  2026-12-09 Martin Weinelt     (upstream/nixos-26.11-small) [Backport release-26.11] policyserv: init at 1.8.1; policyserv-setup-bot: init at 0.0.8 (#599908)

$ nom-build -A nginxStable.tests -A nginxMainline.tests -A nginxStable -A nginxMainline
Finished at 01:06:21 after 1m26s
/nix/store/y667yfllkp01hw3cz1ak325m8a7wp3ng-vm-test-run-nginx
/nix/store/4gi072zsrv3yzcwvb9qnihkqx9zji28d-vm-test-run-nginx
/nix/store/8r265npyk7wzrwz3smyc40fmghvcjj27-container-test-run-nginx-auth-stable
/nix/store/ccfr0xpbqxpkpx2hmgvkzak57cnxn9hr-vm-test-run-nginx-stable
/nix/store/q751244n4szhh66zpiqsvngh4xga4rpm-vm-test-run-nginx-dynamic-modules-stable
/nix/store/mjslfk6996v9zjwc29h4f0vav8kyqcj0-vm-test-run-nginx-etag-stable
/nix/store/hcah6878sid7g4fs8bzvxyabaini1ar5-container-test-run-nginx-etag-compression-stable
/nix/store/vd88lkab4kvmv6wiarvxwfhp4767sfbi-vm-test-run-nginx-globalredirect-stable
/nix/store/m1wp2mhirw5wq5f8by9idjlr06w5wjzm-container-test-run-nginx-grpc-error-pages-stable
/nix/store/n9fp67nz6shc0zzihb06x0idddnzm97k-vm-test-run-nginx-http3-stable
/nix/store/adhrbfkf2cqj0dh9sf0lxvcp3yhv5vza-vm-test-run-nginx-lua-stable
/nix/store/2k15lz1h1ls8zgkqx1qf8vba3va009qh-vm-test-run-nginx-mime-stable
/nix/store/jz0qjwgxg64spy0mlgbddx6kqhixkkgx-vm-test-run-nginx-modsecurity-stable
/nix/store/b7hdlnyakyzkah4m26yl2bizqj691gp8-vm-test-run-nginx-more-headers-stable
/nix/store/y6lcndh4n1q6xkzajmhsm5jwr8a6nfmn-vm-test-run-nginx-njs-stable
/nix/store/27i9xjh47nqx6mf1122cgivcyppg2jph-vm-test-run-nginx-otel-stable
/nix/store/j76bx6hjxj9c1m8vjks7d38fzba3l9d3-vm-test-run-nginx-proxyprotocol-stable
/nix/store/xhpbqcda8gl8hij9imia2vwc19bxblb1-vm-test-run-nginx-pubhtml-stable
/nix/store/kdckan1v2n1mc6xbx2hyq1wplbjlv0q2-vm-test-run-nginx-sso-stable
/nix/store/8ycpc45fyl0gcqa4gfqs04xd4hadnlks-vm-test-run-nginx-status-page-stable
/nix/store/4nqfjizg2kmmwhhh1rrh6v2wz8iyc37k-container-test-run-nginx-tmpdir-stable
/nix/store/92cnvm0pg0v23rh1jndlac0v9757fvpa-container-test-run-nginx-unix-socket-stable
/nix/store/y667yfllkp01hw3cz1ak325m8a7wp3ng-vm-test-run-nginx
/nix/store/4gi072zsrv3yzcwvb9qnihkqx9zji28d-vm-test-run-nginx
/nix/store/cq1ww0fp1g75pfb30yy113n65i3d4y6z-container-test-run-nginx-auth-mainline
/nix/store/s2m2waif2ll9wzccr64rx2fnd60j2ms4-vm-test-run-nginx-mainline
/nix/store/7nc74m19431b9wq6z0m425zfx6mfg003-vm-test-run-nginx-dynamic-modules-mainline
/nix/store/nmjl8g7dszr6iwpk9s4nix2jjjz0ja8j-vm-test-run-nginx-etag-mainline
/nix/store/i8fir168sjyafb65wviy7nmrn5njiqnp-container-test-run-nginx-etag-compression-mainline
/nix/store/75y9aw1m81fpk9jqvbqra25kccr35v39-vm-test-run-nginx-globalredirect-mainline
/nix/store/ymp23cmy9is53v9sr5ga7dglmz7qk33d-container-test-run-nginx-grpc-error-pages-mainline
/nix/store/c1rcs8fgcha85r5vid5awbc3wa7ba742-vm-test-run-nginx-http3-mainline
/nix/store/8x9fglrhw5rz4nslag9kakd9y2l665rv-vm-test-run-nginx-lua-mainline
/nix/store/mjvrgzyxysm4l59i9f5zlkkl6xs24k4g-vm-test-run-nginx-mime-mainline
/nix/store/krjbpg421kvngpp6ksvpf64pmdrm64z7-vm-test-run-nginx-modsecurity-mainline
/nix/store/hj8ya7gc0ihigcy0fl2ddkb5imn5kgyi-vm-test-run-nginx-more-headers-mainline
/nix/store/yij3dx3ck2w42n4668qgzgrfz3fig766-vm-test-run-nginx-njs-mainline
/nix/store/r7q84pz95k91z2n1q73w7l0qa5b26kss-vm-test-run-nginx-otel-mainline
/nix/store/j10s508wwlgmhz3wz5d3737xxl4z3bj0-vm-test-run-nginx-proxyprotocol-mainline
/nix/store/q2s3dmy0s24aw1i3fhhqmaf8r178s61m-vm-test-run-nginx-pubhtml-mainline
/nix/store/s2cfd72qgxgzb5vakfah5b26nmzf3sj2-vm-test-run-nginx-sso-mainline
/nix/store/dwpd98vdz815h74va428sqgybia39cqm-vm-test-run-nginx-status-page-mainline
/nix/store/ldr9wjy8pjg2aljkqqi8dbx1jngqy1hz-container-test-run-nginx-tmpdir-mainline
/nix/store/ld57xhn2i8y2j1vdh52h81wjlcri85n0-container-test-run-nginx-unix-socket-mainline
/nix/store/mdl6qgwb257s6ap2ni8gc838khfpahsh-nginx-1.30.9
/nix/store/2h6pdvwyqczz4hqkanvjwyjn2xhls57f-nginx-1.31.11
```

Reviewed-by: herbetom <herbetom@users.noreply.github.com>
