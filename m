From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, appimageTools: support finalAttrs
Date: Tue, 21 Apr 2026 09:34:52 +0000
Message-ID: <498806.c4287458637@nixpkgs.nixlore.dev>
In-Reply-To: <498806@nixpkgs.nixlore.dev>
References: <498806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498806#issuecomment-4287458637
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the packages failing to build are just download fails.

build logs
```log
these 74 derivations will be built:
  /nix/store/khicras6dyigwkwjhsw5vgr6a9wqabdy-bitscope-chart_2.0.FK22M_amd64.deb.drv
  /nix/store/043jpwf0c4b5j4w3acpa6fk83alcd8jf-bitscope-chart-2.0.FK22M.drv
  /nix/store/gyiyyrgwjin39w9m8zy5jxf7aip8svzq-bitscope-meter_2.0.FK22G_amd64.deb.drv
  /nix/store/2jq9iygj02fiknpa7j3hrs0cxb75hdjn-bitscope-meter-2.0.FK22G.drv
  /nix/store/c000cp1wj6q790wdqzc1f9ppxll2lp56-bitscope-meter-2.0.FK22G-init.drv
  /nix/store/8gfvj3wcxgxsajsb5nbl2igvrwbpfyay-bitscope-meter-2.0.FK22G-bwrap.drv
  /nix/store/0by6gmv8n5mw4lcvs0qi6anl6x9pngfw-bitscope-meter-2.0.FK22G.drv
  /nix/store/f88zqcfwfbnwjkcf4ql7lbmdidl1mnf8-Heptabase-1.87.2.AppImage.drv
  /nix/store/0db4a7c5wgaidqfbxada4kd31kr1bc6j-heptabase-1.87.2-extracted.drv
  /nix/store/df56cv9p8f8gql0qwgbb4wp3dcrjisls-jai-beta-2-026.zip.drv
  /nix/store/w6b39i5hygnx259v8g9avd2ma83zaqv2-jai.drv
  /nix/store/lq0hyi36k5d6p94yrrqw6zzssymkkqc7-jai-0.2.026-init.drv
  /nix/store/5bshih21101ivnf7013pnjnc2p13m7p5-jai-0.2.026-bwrap.drv
  /nix/store/0gdycz99gb73q86nxai2hi54m8agzwza-jai-0.2.026.drv
  /nix/store/4767fswk204bnxpsvl6mcikyslmarmz0-bitscope-display_1.0.EC17A_amd64.deb.drv
  /nix/store/42prh1q9w08iz1nn9pdd1z9aalcfaqxr-bitscope-display-1.0.EC17A.drv
  /nix/store/3vlg6vd02plhnvarzcbxljf328kpv8sk-bitscope-display-1.0.EC17A-init.drv
  /nix/store/0rxxmp7v5l98wlv0rvq0ni7yywhghday-bitscope-display-1.0.EC17A-bwrap.drv
  /nix/store/lah3aiakgvsh7pv08jsb26h044r39wdy-CiscoPacketTracer_900_Ubuntu_64bit.deb.drv
  /nix/store/ylx43d3z32aan7ndrlffsn4srrqfayg9-cisco-packet-tracer-appimage-9.0.0.drv
  /nix/store/18dwy9zdrkhqsf3kl0ym3cbsi9gw5hlf-cisco-packet-tracer-9.0.0-extracted.drv
  /nix/store/f1a148byy8r8ddaqf60njcfiqr3y930y-celeste-linux.zip.drv
  /nix/store/ravvfgfacax76qiz6rjfh8gg1rcw5knq-celeste-unwrapped-1.4.0.0.drv
  /nix/store/rca5c58i3v08v53jg04ndcin64a0y7l1-celeste-1.4.0.0-fhsenv-rootfs.drv
  /nix/store/crr3vmcakxibjl6j28sj7cby89fbqgyp-celeste-1.4.0.0-bwrap.drv
  /nix/store/3hfyhps43rjj35r047j644lzkx2chz9n-celeste-1.4.0.0.drv
  /nix/store/jkyhys0hl5zjch28qrksjk6kcgsbgcx1-PureRef-2.1.1_x64.drv
  /nix/store/whxjz4wbvf46m9n9walyb7qiv3jkqgar-pureref-2.1.1-extracted.drv
  /nix/store/qbsv36fin32s9dai5xfq9795zzf797j7-pureref-2.1.1-init.drv
  /nix/store/gwdz14v3va5mhik397s5jp6x00k7rifr-pureref-2.1.1-bwrap.drv
  /nix/store/5gc2fw3vwfl2y4jjz10jahcbjxyab1mm-pureref-2.1.1.drv
  /nix/store/papyv0yd732xlakrxhhs0f97v7613xkd-bitscope-chart-2.0.FK22M-init.drv
  /nix/store/dacq670g19xv6yc21x0q5ckcw4i6cyah-bitscope-chart-2.0.FK22M-bwrap.drv
  /nix/store/9xlk54sbjal7p8c6qwdxkgmm845w8xa9-bitscope-chart-2.0.FK22M.drv
  /nix/store/iy22bcwajk17k50xc1k6jwm7hjmaf3vl-cisco-packet-tracer-9.0.0-init.drv
  /nix/store/7h3fbf7zi5nzhzxy19mnx3mrmncwr397-cisco-packet-tracer-9.0.0-bwrap.drv
  /nix/store/arw57nl3j9xgln6dah945h872k1pawi3-cisco-packet-tracer-9.0.0.drv
  /nix/store/ql2l424nhvjbjm4f42i9dfpmk8rymsc9-bitscope-server_1.0.FK26A_amd64.deb.drv
  /nix/store/qfsyvmvy2n03j1c870vn2c0h7aab1k4z-bitscope-server-1.0.FK26A.drv
  /nix/store/lgd2b0sby2cs5q2gmapggspi817md35m-bitscope-server-1.0.FK26A-init.drv
  /nix/store/rsz68h0v5a6d5aj0a96m254qg5i1nyxp-bitscope-server-1.0.FK26A-bwrap.drv
  /nix/store/brrha7xfwch3vqnfbl1cgydn37ds4p9l-bitscope-server-1.0.FK26A.drv
  /nix/store/38dxk7drjd87g86pv6nc6l23y98c9g16-bitscope-dso_2.8.FE22H_amd64.deb.drv
  /nix/store/j9cgslqmm9xjqf7gni28bdxk17kvwnph-bitscope-dso-2.8.FE22H.drv
  /nix/store/cbbx0vq1ys2a7xrwbkx4j0cpahrx0zw8-bitscope-dso-2.8.FE22H-init.drv
  /nix/store/p8617y3qzr4ks33iw7ryb4yks5i0lmx2-bitscope-dso-2.8.FE22H-bwrap.drv
  /nix/store/d4n2j40xyfb3j870lj0166ga1gvswmax-bitscope-dso-2.8.FE22H.drv
  /nix/store/l987f802hczr1bg8lv06cvi9ar4952v2-workspacesclient_2025.0.5296_amd64.deb.drv
  /nix/store/67v80dxslzzk1av05qb3bs6v751w3730-workspacesclient-2025.0.5296.drv
  /nix/store/5idfs1xz06y04l98q7c8nml4yr79mcxc-aws-workspaces-2025.0.5296-fhsenv-rootfs.drv
  /nix/store/6i8h247dl89l559cym4kic4ldz2rc8fb-aws-workspaces-2025.0.5296-init.drv
  /nix/store/jjqnlhrjlxwn29z7zczj20s3ixcd1jsv-aws-workspaces-2025.0.5296-bwrap.drv
  /nix/store/hdkfdwmrg025xjmzpsldiczkgylpbr6r-aws-workspaces-2025.0.5296.drv
  /nix/store/ivc0kgip4szm80csv7vas3770ajjszs4-bitscope-display-1.0.EC17A.drv
  /nix/store/8spq4fzg1dshpd3pbdndb86gaa4jjlk5-bitscope-logic_1.2.FC20C_amd64.deb.drv
  /nix/store/4cv6dwm6hkqvyiz6q71xa4ppwyw45h2s-bitscope-logic-1.2.FC20C.drv
  /nix/store/ivcppwwvdx05wj9qljjk9m1y7dlf0sn7-bitscope-logic-1.2.FC20C-init.drv
  /nix/store/756d7mj5ssqi036f98j62l71qk5w7nhm-bitscope-logic-1.2.FC20C-bwrap.drv
  /nix/store/ljclc05jk3pfpaspzpmpzz0vh00ny384-bitscope-logic-1.2.FC20C.drv
  /nix/store/dihvsqnvkiaic491lif0lfmzq18wzq1v-heptabase-1.87.2-init.drv
  /nix/store/8lj374rg99yi933wxjjgqi99fav96gph-heptabase-1.87.2-bwrap.drv
  /nix/store/n7pn26m2vm3pyk88xxm91hhd8l4qvwdv-heptabase-1.87.2.drv
  /nix/store/qyv1sgi94p834z5lag7vqhh4jfigaw28-bitscope-console_1.0.FK29A_amd64.deb.drv
  /nix/store/wd989h5y6lmz0xbzvxxnj8vbii95cf16-bitscope-console-1.0.FK29A.drv
  /nix/store/n56hskhwpl3qn01ns9ahkfmd43i9b9dh-bitscope-console-1.0.FK29A-init.drv
  /nix/store/7as3r0g11kfjqmhb25xh9z2ma809r6pj-bitscope-console-1.0.FK29A-bwrap.drv
  /nix/store/n9ih73ahsw2jlks4kv2czi6ay25jsymz-bitscope-console-1.0.FK29A.drv
  /nix/store/9pl171n82r2isyj2fbvsf556cvgmq92x-bitscope-proto_0.9.FG13B_amd64.deb.drv
  /nix/store/5vd3hn2whi90akfd8x7q8sv0w990281s-bitscope-proto-0.9.FG13B.drv
  /nix/store/2xf1ypyq2w9l58wlp3vs2mqpv117dgvk-bitscope-proto-0.9.FG13B-init.drv
  /nix/store/s4jjq6s54fcz2ygynqfr8mzkihv17gnp-bitscope-proto-0.9.FG13B-bwrap.drv
  /nix/store/zdcvazw13q3c1qaqjgpz4mrjrbpbdzga-bitscope-proto-0.9.FG13B.drv
  /nix/store/1rx64j7y6bnqf1y76963g0mrp9dv9as7-env.drv
  /nix/store/8flr63x3b415xf133ddkqnmxy067viqr-review-shell.drv
Heptabase-1.87.2.AppImage> building '/nix/store/f88zqcfwfbnwjkcf4ql7lbmdidl1mnf8-Heptabase-1.87.2.AppImage.drv'
PureRef-2.1.1_x> building '/nix/store/jkyhys0hl5zjch28qrksjk6kcgsbgcx1-PureRef-2.1.1_x64.drv'
Heptabase-1.87.2.AppImage> structuredAttrs is enabled
Heptabase-1.87.2.AppImage> 
Heptabase-1.87.2.AppImage> trying https://github.com/heptameta/project-meta/releases/download/v1.87.2/Heptabase-1.87.2.AppImage
Heptabase-1.87.2.AppImage>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
Heptabase-1.87.2.AppImage>                                  Dload  Upload  Total   Spent   Left   Speed
Heptabase-1.87.2.AppImage>   0      0   0      0   0      0      0      0                              0
Heptabase-1.87.2.AppImage> curl: (22) The requested URL returned error: 404
Heptabase-1.87.2.AppImage> Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
PureRef-2.1.1_x>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
PureRef-2.1.1_x>                                  Dload  Upload  Total   Spent   Left   Speed
PureRef-2.1.1_x>   0      0   0      0   0      0      0      0                              0
Heptabase-1.87.2.AppImage>   0      0   0      0   0      0      0      0                              0
Heptabase-1.87.2.AppImage> curl: (22) The requested URL returned error: 404
Heptabase-1.87.2.AppImage> Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries 
Heptabase-1.87.2.AppImage> Warning: left.
PureRef-2.1.1_x> 100 30.37M 100 30.37M   0      0 28.38M      0   00:01   00:01              0
error: hash mismatch in fixed-output derivation '/nix/store/jkyhys0hl5zjch28qrksjk6kcgsbgcx1-PureRef-2.1.1_x64.drv':
         specified: sha256-Dyozn6WJ93AvXavlW3xmY5p5TsQxU+dJkogEBE8e+zs=
            got:    sha256-aGHhesJ6JJQpuRbDgASjpY4e28WHaVSFNEgGZmG7U3g=
jai-beta-2-026.zip> building '/nix/store/df56cv9p8f8gql0qwgbb4wp3dcrjisls-jai-beta-2-026.zip.drv'
error: Cannot build '/nix/store/whxjz4wbvf46m9n9walyb7qiv3jkqgar-pureref-2.1.1-extracted.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/70m84b8l2mpppqm2hixcwf2dmhr9slaz-pureref-2.1.1-extracted
error: Build failed due to failed dependency
error: Cannot build '/nix/store/qbsv36fin32s9dai5xfq9795zzf797j7-pureref-2.1.1-init.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/h2vb39738xkf8if2fpb54q2a0csjka0f-pureref-2.1.1-init
error: Cannot build '/nix/store/gwdz14v3va5mhik397s5jp6x00k7rifr-pureref-2.1.1-bwrap.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1ffp1kh3r57knjw4c9rsgscln028zj4x-pureref-2.1.1-bwrap
error: Cannot build '/nix/store/5gc2fw3vwfl2y4jjz10jahcbjxyab1mm-pureref-2.1.1.drv'.
       Reason: 3 dependencies failed.
       Output paths:
         /nix/store/x9sg5h20m3cvf6hkr2ilfw6zgnnx1lx6-pureref-2.1.1
jai-beta-2-026.zip> The language is not yet public. If you are in the closed beta, download the zip file and run the following command:
jai-beta-2-026.zip>   nix-store --add-fixed sha256 jai-beta-2-026.zip
error: Cannot build '/nix/store/df56cv9p8f8gql0qwgbb4wp3dcrjisls-jai-beta-2-026.zip.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/rqakmjagbr3yx4bilb2hy5vhf6grgny0-jai-beta-2-026.zip
       Last 2 log lines:
       > The language is not yet public. If you are in the closed beta, download the zip file and run the following command:
       >   nix-store --add-fixed sha256 jai-beta-2-026.zip
       For full logs, run:
         nix log /nix/store/df56cv9p8f8gql0qwgbb4wp3dcrjisls-jai-beta-2-026.zip.drv
workspacesclient_2025.0.5296_amd64.deb> building '/nix/store/l987f802hczr1bg8lv06cvi9ar4952v2-workspacesclient_2025.0.5296_amd64.deb.drv'
error: Cannot build '/nix/store/w6b39i5hygnx259v8g9avd2ma83zaqv2-jai.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/52w90znndqgiwm6l9fw2hb8c71d1m3vb-jai
error: Cannot build '/nix/store/lq0hyi36k5d6p94yrrqw6zzssymkkqc7-jai-0.2.026-init.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/r3py76ly73j6rnks9p7lyr9fvcbvwq9l-jai-0.2.026-init
error: Cannot build '/nix/store/5bshih21101ivnf7013pnjnc2p13m7p5-jai-0.2.026-bwrap.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/yysk5dqajaybdcifmfncb1m4mbvizfkq-jai-0.2.026-bwrap
error: Cannot build '/nix/store/0gdycz99gb73q86nxai2hi54m8agzwza-jai-0.2.026.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/28mpgxqyc9y6aqmijyyvpghisd9p8n67-jai-0.2.026
workspacesclient_2025.0.5296_amd64.deb> structuredAttrs is enabled
workspacesclient_2025.0.5296_amd64.deb> 
workspacesclient_2025.0.5296_amd64.deb> trying https://d3nt0h4h6pmmc4.cloudfront.net/ubuntu/dists/jammy/main/binary-amd64/workspacesclient_2025.0.5296_amd64.deb
workspacesclient_2025.0.5296_amd64.deb>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
workspacesclient_2025.0.5296_amd64.deb>                                  Dload  Upload  Total   Spent   Left   Speed
workspacesclient_2025.0.5296_amd64.deb>   0      0   0      0   0      0      0      0                              0
workspacesclient_2025.0.5296_amd64.deb> curl: (22) The requested URL returned error: 403
workspacesclient_2025.0.5296_amd64.deb> Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
Heptabase-1.87.2.AppImage>   0      0   0      0   0      0      0      0                              0
Heptabase-1.87.2.AppImage> curl: (22) The requested URL returned error: 404
Heptabase-1.87.2.AppImage> Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
workspacesclient_2025.0.5296_amd64.deb>   0      0   0      0   0      0      0      0                              0
workspacesclient_2025.0.5296_amd64.deb> curl: (22) The requested URL returned error: 403
workspacesclient_2025.0.5296_amd64.deb> Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries 
workspacesclient_2025.0.5296_amd64.deb> Warning: left.
workspacesclient_2025.0.5296_amd64.deb>   0      0   0      0   0      0      0      0                              0
workspacesclient_2025.0.5296_amd64.deb> curl: (22) The requested URL returned error: 403
workspacesclient_2025.0.5296_amd64.deb> Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
Heptabase-1.87.2.AppImage>   0      0   0      0   0      0      0      0                              0
Heptabase-1.87.2.AppImage> curl: (22) The requested URL returned error: 404
Heptabase-1.87.2.AppImage> error: cannot download Heptabase-1.87.2.AppImage from any mirror
error: Cannot build '/nix/store/f88zqcfwfbnwjkcf4ql7lbmdidl1mnf8-Heptabase-1.87.2.AppImage.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/bjmw3vwal87r937772zd60ir4bv2anls-Heptabase-1.87.2.AppImage
       Last 18 log lines:
       > structuredAttrs is enabled
       >
       > trying https://github.com/heptameta/project-meta/releases/download/v1.87.2/Heptabase-1.87.2.AppImage
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download Heptabase-1.87.2.AppImage from any mirror
       For full logs, run:
         nix log /nix/store/f88zqcfwfbnwjkcf4ql7lbmdidl1mnf8-Heptabase-1.87.2.AppImage.drv
celeste-linux.zip> building '/nix/store/f1a148byy8r8ddaqf60njcfiqr3y930y-celeste-linux.zip.drv'
error: Cannot build '/nix/store/0db4a7c5wgaidqfbxada4kd31kr1bc6j-heptabase-1.87.2-extracted.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/w5vq9vycsin2h1gsjka8ankqgkm0kn0y-heptabase-1.87.2-extracted
error: Cannot build '/nix/store/dihvsqnvkiaic491lif0lfmzq18wzq1v-heptabase-1.87.2-init.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lqkd4m50nqz5hlak50q80hs827b3zn5i-heptabase-1.87.2-init
error: Cannot build '/nix/store/8lj374rg99yi933wxjjgqi99fav96gph-heptabase-1.87.2-bwrap.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6np2sh9x06bnlch7y2nhmz05mkm4d8f2-heptabase-1.87.2-bwrap
error: Cannot build '/nix/store/n7pn26m2vm3pyk88xxm91hhd8l4qvwdv-heptabase-1.87.2.drv'.
       Reason: 3 dependencies failed.
       Output paths:
         /nix/store/wmrac59xsmsrscdys83b1qnjyx8mms1h-heptabase-1.87.2
celeste-linux.zip> structuredAttrs is enabled
celeste-linux.zip> Error: Either set the environment variable NIX_ITCHIO_API_KEY (for the nix-daemon in multi user mode) or manually download celeste-linux.zip from https://maddymakesgamesinc.itch.io/celeste and add it to the nix store.
error: Cannot build '/nix/store/f1a148byy8r8ddaqf60njcfiqr3y930y-celeste-linux.zip.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/szhjaxqajd6xns8pmirndb63l4fzwy9p-celeste-linux.zip
       Last 2 log lines:
       > structuredAttrs is enabled
       > Error: Either set the environment variable NIX_ITCHIO_API_KEY (for the nix-daemon in multi user mode) or manually download celeste-linux.zip from https://maddymakesgamesinc.itch.io/celeste and add it to the nix store.
       For full logs, run:
         nix log /nix/store/f1a148byy8r8ddaqf60njcfiqr3y930y-celeste-linux.zip.drv
bitscope-proto_0.9.FG13B_amd64.deb> building '/nix/store/9pl171n82r2isyj2fbvsf556cvgmq92x-bitscope-proto_0.9.FG13B_amd64.deb.drv'
error: Cannot build '/nix/store/ravvfgfacax76qiz6rjfh8gg1rcw5knq-celeste-unwrapped-1.4.0.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/c3b179gz0g9ymndirza8mkqf80y6v0bz-celeste-unwrapped-1.4.0.0
error: Cannot build '/nix/store/rca5c58i3v08v53jg04ndcin64a0y7l1-celeste-1.4.0.0-fhsenv-rootfs.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8gjc9z0vzz1kafycfc0ahidzwdkf5c93-celeste-1.4.0.0-fhsenv-rootfs
error: Cannot build '/nix/store/crr3vmcakxibjl6j28sj7cby89fbqgyp-celeste-1.4.0.0-bwrap.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xzyjayjz7na2rs0fb5rzjdvh0sc6k7c4-celeste-1.4.0.0-bwrap
error: Cannot build '/nix/store/3hfyhps43rjj35r047j644lzkx2chz9n-celeste-1.4.0.0.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/ma22z4z36xlwkiq13a7vxvm5ri7p1lx8-celeste-1.4.0.0
bitscope-proto_0.9.FG13B_amd64.deb> structuredAttrs is enabled
bitscope-proto_0.9.FG13B_amd64.deb> 
bitscope-proto_0.9.FG13B_amd64.deb> trying http://bitscope.com/download/files/bitscope-proto_0.9.FG13B_amd64.deb
bitscope-proto_0.9.FG13B_amd64.deb>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
bitscope-proto_0.9.FG13B_amd64.deb>                                  Dload  Upload  Total   Spent   Left   Speed
workspacesclient_2025.0.5296_amd64.deb>   0      0   0      0   0      0      0      0                              0
workspacesclient_2025.0.5296_amd64.deb> curl: (22) The requested URL returned error: 403
workspacesclient_2025.0.5296_amd64.deb> error: cannot download workspacesclient_2025.0.5296_amd64.deb from any mirror
error: Cannot build '/nix/store/l987f802hczr1bg8lv06cvi9ar4952v2-workspacesclient_2025.0.5296_amd64.deb.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/dpsb2kff09kkg46lhf8wfmlv8s0dlspv-workspacesclient_2025.0.5296_amd64.deb
       Last 18 log lines:
       > structuredAttrs is enabled
       >
       > trying https://d3nt0h4h6pmmc4.cloudfront.net/ubuntu/dists/jammy/main/binary-amd64/workspacesclient_2025.0.5296_amd64.deb
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 403
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 403
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 403
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 403
       > error: cannot download workspacesclient_2025.0.5296_amd64.deb from any mirror
       For full logs, run:
         nix log /nix/store/l987f802hczr1bg8lv06cvi9ar4952v2-workspacesclient_2025.0.5296_amd64.deb.drv
bitscope-server_1.0.FK26A_amd64.deb> building '/nix/store/ql2l424nhvjbjm4f42i9dfpmk8rymsc9-bitscope-server_1.0.FK26A_amd64.deb.drv'
error: Cannot build '/nix/store/67v80dxslzzk1av05qb3bs6v751w3730-workspacesclient-2025.0.5296.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hqwbvmf4gfcjy5r1ki4c9zg14zmwc8pv-workspacesclient-2025.0.5296
error: Cannot build '/nix/store/5idfs1xz06y04l98q7c8nml4yr79mcxc-aws-workspaces-2025.0.5296-fhsenv-rootfs.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/pdajiq822s4cmw4nrlbwn4nfl0yzwyxp-aws-workspaces-2025.0.5296-fhsenv-rootfs
error: Cannot build '/nix/store/6i8h247dl89l559cym4kic4ldz2rc8fb-aws-workspaces-2025.0.5296-init.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/vx0g7ggdh2jschabksp8v50l6frpx155-aws-workspaces-2025.0.5296-init
error: Cannot build '/nix/store/jjqnlhrjlxwn29z7zczj20s3ixcd1jsv-aws-workspaces-2025.0.5296-bwrap.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/5h3r1ks0fm29hqx97fnmgyf191fqb1c2-aws-workspaces-2025.0.5296-bwrap
error: Cannot build '/nix/store/hdkfdwmrg025xjmzpsldiczkgylpbr6r-aws-workspaces-2025.0.5296.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/41vbrn69yki605dl9cs0dw5pgq0ycxiq-aws-workspaces-2025.0.5296
bitscope-server_1.0.FK26A_amd64.deb> structuredAttrs is enabled
bitscope-server_1.0.FK26A_amd64.deb> 
bitscope-server_1.0.FK26A_amd64.deb> trying http://bitscope.com/download/files/bitscope-server_1.0.FK26A_amd64.deb
bitscope-server_1.0.FK26A_amd64.deb>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
bitscope-server_1.0.FK26A_amd64.deb>                                  Dload  Upload  Total   Spent   Left   Speed
bitscope-proto_0.9.FG13B_amd64.deb>   0      0   0      0   0      0      0      0           02:15              0
bitscope-server_1.0.FK26A_amd64.deb>   0      0   0      0   0      0      0      0           02:13              0
bitscope-server_1.0.FK26A_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 133328 ms: Could not connect to server
bitscope-proto_0.9.FG13B_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 136007 ms: Could not connect to server
bitscope-proto_0.9.FG13B_amd64.deb> Warning: Problem : timeout. Will retry in 1 second. 3 retries left.
bitscope-server_1.0.FK26A_amd64.deb> Warning: Problem : timeout. Will retry in 1 second. 3 retries left.
bitscope-proto_0.9.FG13B_amd64.deb>   0      0   0      0   0      0      0      0           02:13              0
bitscope-proto_0.9.FG13B_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 134158 ms: Could not connect to server
bitscope-proto_0.9.FG13B_amd64.deb> Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
bitscope-server_1.0.FK26A_amd64.deb>   0      0   0      0   0      0      0      0           02:13              0
bitscope-server_1.0.FK26A_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 134159 ms: Could not connect to server
bitscope-server_1.0.FK26A_amd64.deb> Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
bitscope-proto_0.9.FG13B_amd64.deb>   0      0   0      0   0      0      0      0           02:12              0
bitscope-server_1.0.FK26A_amd64.deb>   0      0   0      0   0      0      0      0           02:12              0
bitscope-server_1.0.FK26A_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 133157 ms: Could not connect to server
bitscope-proto_0.9.FG13B_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 133158 ms: Could not connect to server
bitscope-server_1.0.FK26A_amd64.deb> Warning: Problem : timeout. Will retry in 4 seconds. 1 retry left.
bitscope-proto_0.9.FG13B_amd64.deb> Warning: Problem : timeout. Will retry in 4 seconds. 1 retry left.
bitscope-proto_0.9.FG13B_amd64.deb>   0      0   0      0   0      0      0      0           02:15              0
bitscope-proto_0.9.FG13B_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 135252 ms: Could not connect to server
bitscope-server_1.0.FK26A_amd64.deb>   0      0   0      0   0      0      0      0           02:15              0
bitscope-server_1.0.FK26A_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 135254 ms: Could not connect to server
bitscope-server_1.0.FK26A_amd64.deb> error: cannot download bitscope-server_1.0.FK26A_amd64.deb from any mirror
error: Cannot build '/nix/store/ql2l424nhvjbjm4f42i9dfpmk8rymsc9-bitscope-server_1.0.FK26A_amd64.deb.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/lksa0rmk4li9dml424q22pgjphby3vp7-bitscope-server_1.0.FK26A_amd64.deb
       Last 17 log lines:
       > structuredAttrs is enabled
       >
       > trying http://bitscope.com/download/files/bitscope-server_1.0.FK26A_amd64.deb
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0           02:13              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 133328 ms: Could not connect to server
       > Warning: Problem : timeout. Will retry in 1 second. 3 retries left.
       >   0      0   0      0   0      0      0      0           02:13              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 134159 ms: Could not connect to server
       > Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
       >   0      0   0      0   0      0      0      0           02:12              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 133157 ms: Could not connect to server
       > Warning: Problem : timeout. Will retry in 4 seconds. 1 retry left.
       >   0      0   0      0   0      0      0      0           02:15              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 135254 ms: Could not connect to server
       > error: cannot download bitscope-server_1.0.FK26A_amd64.deb from any mirror
       For full logs, run:
         nix log /nix/store/ql2l424nhvjbjm4f42i9dfpmk8rymsc9-bitscope-server_1.0.FK26A_amd64.deb.drv
bitscope-meter_2.0.FK22G_amd64.deb> building '/nix/store/gyiyyrgwjin39w9m8zy5jxf7aip8svzq-bitscope-meter_2.0.FK22G_amd64.deb.drv'
error: Cannot build '/nix/store/qfsyvmvy2n03j1c870vn2c0h7aab1k4z-bitscope-server-1.0.FK26A.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9xib7khrhrk8w65dhw492xynbyy784wd-bitscope-server-1.0.FK26A
error: Cannot build '/nix/store/lgd2b0sby2cs5q2gmapggspi817md35m-bitscope-server-1.0.FK26A-init.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/v0s5jqwmzmp79i55a3z7mgyk68x8yma0-bitscope-server-1.0.FK26A-init
error: Cannot build '/nix/store/rsz68h0v5a6d5aj0a96m254qg5i1nyxp-bitscope-server-1.0.FK26A-bwrap.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6ws1i1if9yg2rg6b6wbwh967vszz0dc7-bitscope-server-1.0.FK26A-bwrap
error: Cannot build '/nix/store/brrha7xfwch3vqnfbl1cgydn37ds4p9l-bitscope-server-1.0.FK26A.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/dp216gasbwpbd94mm1lca5w7h0gc1d8m-bitscope-server-1.0.FK26A
bitscope-proto_0.9.FG13B_amd64.deb> error: cannot download bitscope-proto_0.9.FG13B_amd64.deb from any mirror
error: Cannot build '/nix/store/9pl171n82r2isyj2fbvsf556cvgmq92x-bitscope-proto_0.9.FG13B_amd64.deb.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/mwzypqs6gmh2vgacwbr74mv7qfb8yn2d-bitscope-proto_0.9.FG13B_amd64.deb
       Last 17 log lines:
       > structuredAttrs is enabled
       >
       > trying http://bitscope.com/download/files/bitscope-proto_0.9.FG13B_amd64.deb
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0           02:15              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 136007 ms: Could not connect to server
       > Warning: Problem : timeout. Will retry in 1 second. 3 retries left.
       >   0      0   0      0   0      0      0      0           02:13              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 134158 ms: Could not connect to server
       > Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
       >   0      0   0      0   0      0      0      0           02:12              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 133158 ms: Could not connect to server
       > Warning: Problem : timeout. Will retry in 4 seconds. 1 retry left.
       >   0      0   0      0   0      0      0      0           02:15              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 135252 ms: Could not connect to server
       > error: cannot download bitscope-proto_0.9.FG13B_amd64.deb from any mirror
       For full logs, run:
         nix log /nix/store/9pl171n82r2isyj2fbvsf556cvgmq92x-bitscope-proto_0.9.FG13B_amd64.deb.drv
bitscope-display_1.0.EC17A_amd64.deb> building '/nix/store/4767fswk204bnxpsvl6mcikyslmarmz0-bitscope-display_1.0.EC17A_amd64.deb.drv'
error: Cannot build '/nix/store/5vd3hn2whi90akfd8x7q8sv0w990281s-bitscope-proto-0.9.FG13B.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/b7vxalk5plbcmnlwfr7bqrmdm47xlxfy-bitscope-proto-0.9.FG13B
error: Cannot build '/nix/store/2xf1ypyq2w9l58wlp3vs2mqpv117dgvk-bitscope-proto-0.9.FG13B-init.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zlavbi8lq4pxhrz555q8kj25m4id6976-bitscope-proto-0.9.FG13B-init
error: Cannot build '/nix/store/s4jjq6s54fcz2ygynqfr8mzkihv17gnp-bitscope-proto-0.9.FG13B-bwrap.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/811hryb2ahplpdh9d2ylfgql3i4qdi5v-bitscope-proto-0.9.FG13B-bwrap
error: Cannot build '/nix/store/zdcvazw13q3c1qaqjgpz4mrjrbpbdzga-bitscope-proto-0.9.FG13B.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/63fn104yapvqcq1zlcpcsk8dj5n20449-bitscope-proto-0.9.FG13B
bitscope-meter_2.0.FK22G_amd64.deb> structuredAttrs is enabled
bitscope-display_1.0.EC17A_amd64.deb> structuredAttrs is enabled
bitscope-meter_2.0.FK22G_amd64.deb> 
bitscope-meter_2.0.FK22G_amd64.deb> trying http://bitscope.com/download/files/bitscope-meter_2.0.FK22G_amd64.deb
bitscope-meter_2.0.FK22G_amd64.deb>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
bitscope-meter_2.0.FK22G_amd64.deb>                                  Dload  Upload  Total   Spent   Left   Speed
bitscope-display_1.0.EC17A_amd64.deb> 
bitscope-display_1.0.EC17A_amd64.deb> trying http://bitscope.com/download/files/bitscope-display_1.0.EC17A_amd64.deb
bitscope-display_1.0.EC17A_amd64.deb>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
bitscope-display_1.0.EC17A_amd64.deb>                                  Dload  Upload  Total   Spent   Left   Speed
bitscope-display_1.0.EC17A_amd64.deb>   0      0   0      0   0      0      0      0           02:14              0
bitscope-display_1.0.EC17A_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 134841 ms: Could not connect to server
bitscope-display_1.0.EC17A_amd64.deb> Warning: Problem : timeout. Will retry in 1 second. 3 retries left.
bitscope-meter_2.0.FK22G_amd64.deb>   0      0   0      0   0      0      0      0           02:14              0
bitscope-meter_2.0.FK22G_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 134865 ms: Could not connect to server
bitscope-meter_2.0.FK22G_amd64.deb> Warning: Problem : timeout. Will retry in 1 second. 3 retries left.
bitscope-display_1.0.EC17A_amd64.deb>   0      0   0      0   0      0      0      0           02:13              0
bitscope-meter_2.0.FK22G_amd64.deb>   0      0   0      0   0      0      0      0           02:13              0
bitscope-meter_2.0.FK22G_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 134158 ms: Could not connect to server
bitscope-meter_2.0.FK22G_amd64.deb> Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
bitscope-display_1.0.EC17A_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 134159 ms: Could not connect to server
bitscope-display_1.0.EC17A_amd64.deb> Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
bitscope-meter_2.0.FK22G_amd64.deb>   0      0   0      0   0      0      0      0           02:12              0
bitscope-meter_2.0.FK22G_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 133158 ms: Could not connect to server
bitscope-meter_2.0.FK22G_amd64.deb> Warning: Problem : timeout. Will retry in 4 seconds. 1 retry left.
bitscope-display_1.0.EC17A_amd64.deb>   0      0   0      0   0      0      0      0           02:12              0
bitscope-display_1.0.EC17A_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 133159 ms: Could not connect to server
bitscope-display_1.0.EC17A_amd64.deb> Warning: Problem : timeout. Will retry in 4 seconds. 1 retry left.
bitscope-display_1.0.EC17A_amd64.deb>   0      0   0      0   0      0      0      0           02:14              0
bitscope-display_1.0.EC17A_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 135251 ms: Could not connect to server
bitscope-meter_2.0.FK22G_amd64.deb>   0      0   0      0   0      0      0      0           02:14              0
bitscope-meter_2.0.FK22G_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 135252 ms: Could not connect to server
bitscope-display_1.0.EC17A_amd64.deb> error: cannot download bitscope-display_1.0.EC17A_amd64.deb from any mirror
error: Cannot build '/nix/store/4767fswk204bnxpsvl6mcikyslmarmz0-bitscope-display_1.0.EC17A_amd64.deb.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/lqjr7b0iw031q8z0fvpq9xxyfrcp8il7-bitscope-display_1.0.EC17A_amd64.deb
       Last 17 log lines:
       > structuredAttrs is enabled
       >
       > trying http://bitscope.com/download/files/bitscope-display_1.0.EC17A_amd64.deb
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0           02:14              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 134841 ms: Could not connect to server
       > Warning: Problem : timeout. Will retry in 1 second. 3 retries left.
       >   0      0   0      0   0      0      0      0           02:13              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 134159 ms: Could not connect to server
       > Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
       >   0      0   0      0   0      0      0      0           02:12              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 133159 ms: Could not connect to server
       > Warning: Problem : timeout. Will retry in 4 seconds. 1 retry left.
       >   0      0   0      0   0      0      0      0           02:14              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 135251 ms: Could not connect to server
       > error: cannot download bitscope-display_1.0.EC17A_amd64.deb from any mirror
       For full logs, run:
         nix log /nix/store/4767fswk204bnxpsvl6mcikyslmarmz0-bitscope-display_1.0.EC17A_amd64.deb.drv
bitscope-dso_2.8.FE22H_amd64.deb> building '/nix/store/38dxk7drjd87g86pv6nc6l23y98c9g16-bitscope-dso_2.8.FE22H_amd64.deb.drv'
error: Cannot build '/nix/store/42prh1q9w08iz1nn9pdd1z9aalcfaqxr-bitscope-display-1.0.EC17A.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ajc0270cwcg07agml74s128adnr30hvs-bitscope-display-1.0.EC17A
error: Cannot build '/nix/store/3vlg6vd02plhnvarzcbxljf328kpv8sk-bitscope-display-1.0.EC17A-init.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ymzlzyczh8six1gn3frinzx9bypfhz36-bitscope-display-1.0.EC17A-init
error: Cannot build '/nix/store/0rxxmp7v5l98wlv0rvq0ni7yywhghday-bitscope-display-1.0.EC17A-bwrap.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/l7rd2nd19nhj9r5hklis5k0ikqsc46wy-bitscope-display-1.0.EC17A-bwrap
error: Cannot build '/nix/store/ivc0kgip4szm80csv7vas3770ajjszs4-bitscope-display-1.0.EC17A.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/h2xwm8gsybnikmarbafis9rj4gqqr898-bitscope-display-1.0.EC17A
bitscope-meter_2.0.FK22G_amd64.deb> error: cannot download bitscope-meter_2.0.FK22G_amd64.deb from any mirror
error: Cannot build '/nix/store/gyiyyrgwjin39w9m8zy5jxf7aip8svzq-bitscope-meter_2.0.FK22G_amd64.deb.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/pl0nlp1lkrbf6vfhrl15hnip7nmslyic-bitscope-meter_2.0.FK22G_amd64.deb
       Last 17 log lines:
       > structuredAttrs is enabled
       >
       > trying http://bitscope.com/download/files/bitscope-meter_2.0.FK22G_amd64.deb
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0           02:14              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 134865 ms: Could not connect to server
       > Warning: Problem : timeout. Will retry in 1 second. 3 retries left.
       >   0      0   0      0   0      0      0      0           02:13              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 134158 ms: Could not connect to server
       > Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
       >   0      0   0      0   0      0      0      0           02:12              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 133158 ms: Could not connect to server
       > Warning: Problem : timeout. Will retry in 4 seconds. 1 retry left.
       >   0      0   0      0   0      0      0      0           02:14              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 135252 ms: Could not connect to server
       > error: cannot download bitscope-meter_2.0.FK22G_amd64.deb from any mirror
       For full logs, run:
         nix log /nix/store/gyiyyrgwjin39w9m8zy5jxf7aip8svzq-bitscope-meter_2.0.FK22G_amd64.deb.drv
bitscope-logic_1.2.FC20C_amd64.deb> building '/nix/store/8spq4fzg1dshpd3pbdndb86gaa4jjlk5-bitscope-logic_1.2.FC20C_amd64.deb.drv'
error: Cannot build '/nix/store/2jq9iygj02fiknpa7j3hrs0cxb75hdjn-bitscope-meter-2.0.FK22G.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0igw4nd9jvs74qn9a3qbysvrc6kfzlna-bitscope-meter-2.0.FK22G
error: Cannot build '/nix/store/c000cp1wj6q790wdqzc1f9ppxll2lp56-bitscope-meter-2.0.FK22G-init.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lxb4054a3l3zzzd1997n03xhphzs451j-bitscope-meter-2.0.FK22G-init
error: Cannot build '/nix/store/8gfvj3wcxgxsajsb5nbl2igvrwbpfyay-bitscope-meter-2.0.FK22G-bwrap.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/niyl67i1vajgirp85p40zbybn1q6pw7s-bitscope-meter-2.0.FK22G-bwrap
error: Cannot build '/nix/store/0by6gmv8n5mw4lcvs0qi6anl6x9pngfw-bitscope-meter-2.0.FK22G.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/93d9s0451i0ynm8c6knwq0pjzibqvfpa-bitscope-meter-2.0.FK22G
bitscope-dso_2.8.FE22H_amd64.deb> structuredAttrs is enabled
bitscope-logic_1.2.FC20C_amd64.deb> structuredAttrs is enabled
bitscope-dso_2.8.FE22H_amd64.deb> 
bitscope-dso_2.8.FE22H_amd64.deb> trying http://bitscope.com/download/files/bitscope-dso_2.8.FE22H_amd64.deb
bitscope-dso_2.8.FE22H_amd64.deb>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
bitscope-dso_2.8.FE22H_amd64.deb>                                  Dload  Upload  Total   Spent   Left   Speed
bitscope-logic_1.2.FC20C_amd64.deb> 
bitscope-logic_1.2.FC20C_amd64.deb> trying http://bitscope.com/download/files/bitscope-logic_1.2.FC20C_amd64.deb
bitscope-logic_1.2.FC20C_amd64.deb>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
bitscope-logic_1.2.FC20C_amd64.deb>                                  Dload  Upload  Total   Spent   Left   Speed
bitscope-dso_2.8.FE22H_amd64.deb>   0      0   0      0   0      0      0      0           02:14              0
bitscope-dso_2.8.FE22H_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 134754 ms: Could not connect to server
bitscope-dso_2.8.FE22H_amd64.deb> Warning: Problem : timeout. Will retry in 1 second. 3 retries left.
bitscope-logic_1.2.FC20C_amd64.deb>   0      0   0      0   0      0      0      0           02:14              0
bitscope-logic_1.2.FC20C_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 134723 ms: Could not connect to server
bitscope-logic_1.2.FC20C_amd64.deb> Warning: Problem : timeout. Will retry in 1 second. 3 retries left.
bitscope-dso_2.8.FE22H_amd64.deb>   0      0   0      0   0      0      0      0           02:13              0
bitscope-logic_1.2.FC20C_amd64.deb>   0      0   0      0   0      0      0      0           02:13              0
bitscope-dso_2.8.FE22H_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 134160 ms: Could not connect to server
bitscope-dso_2.8.FE22H_amd64.deb> Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
bitscope-logic_1.2.FC20C_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 134158 ms: Could not connect to server
bitscope-logic_1.2.FC20C_amd64.deb> Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
bitscope-logic_1.2.FC20C_amd64.deb>   0      0   0      0   0      0      0      0           02:12              0
bitscope-logic_1.2.FC20C_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 133157 ms: Could not connect to server
bitscope-logic_1.2.FC20C_amd64.deb> Warning: Problem : timeout. Will retry in 4 seconds. 1 retry left.
bitscope-dso_2.8.FE22H_amd64.deb>   0      0   0      0   0      0      0      0           02:12              0
bitscope-dso_2.8.FE22H_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 133159 ms: Could not connect to server
bitscope-dso_2.8.FE22H_amd64.deb> Warning: Problem : timeout. Will retry in 4 seconds. 1 retry left.
bitscope-dso_2.8.FE22H_amd64.deb>   0      0   0      0   0      0      0      0           02:14              0
bitscope-logic_1.2.FC20C_amd64.deb>   0      0   0      0   0      0      0      0           02:14              0
bitscope-logic_1.2.FC20C_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 135253 ms: Could not connect to server
bitscope-dso_2.8.FE22H_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 135255 ms: Could not connect to server
bitscope-dso_2.8.FE22H_amd64.deb> error: cannot download bitscope-dso_2.8.FE22H_amd64.deb from any mirror
bitscope-logic_1.2.FC20C_amd64.deb> error: cannot download bitscope-logic_1.2.FC20C_amd64.deb from any mirror
error: Cannot build '/nix/store/38dxk7drjd87g86pv6nc6l23y98c9g16-bitscope-dso_2.8.FE22H_amd64.deb.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/acsc0rq7w5qi6zrpw19ygyg10g9pg2k7-bitscope-dso_2.8.FE22H_amd64.deb
       Last 17 log lines:
       > structuredAttrs is enabled
       >
       > trying http://bitscope.com/download/files/bitscope-dso_2.8.FE22H_amd64.deb
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0           02:14              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 134754 ms: Could not connect to server
       > Warning: Problem : timeout. Will retry in 1 second. 3 retries left.
       >   0      0   0      0   0      0      0      0           02:13              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 134160 ms: Could not connect to server
       > Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
       >   0      0   0      0   0      0      0      0           02:12              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 133159 ms: Could not connect to server
       > Warning: Problem : timeout. Will retry in 4 seconds. 1 retry left.
       >   0      0   0      0   0      0      0      0           02:14              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 135255 ms: Could not connect to server
       > error: cannot download bitscope-dso_2.8.FE22H_amd64.deb from any mirror
       For full logs, run:
         nix log /nix/store/38dxk7drjd87g86pv6nc6l23y98c9g16-bitscope-dso_2.8.FE22H_amd64.deb.drv
bitscope-chart_2.0.FK22M_amd64.deb> building '/nix/store/khicras6dyigwkwjhsw5vgr6a9wqabdy-bitscope-chart_2.0.FK22M_amd64.deb.drv'
error: Cannot build '/nix/store/j9cgslqmm9xjqf7gni28bdxk17kvwnph-bitscope-dso-2.8.FE22H.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xad3cnynrm0aikfppf243z5jx1s4y038-bitscope-dso-2.8.FE22H
error: Cannot build '/nix/store/cbbx0vq1ys2a7xrwbkx4j0cpahrx0zw8-bitscope-dso-2.8.FE22H-init.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/g3zlpjacjpmlpxyphcyjfhvg54zxfbxc-bitscope-dso-2.8.FE22H-init
error: Cannot build '/nix/store/p8617y3qzr4ks33iw7ryb4yks5i0lmx2-bitscope-dso-2.8.FE22H-bwrap.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/mhlxvgwgki1s6q8jk398snghan7mhmhl-bitscope-dso-2.8.FE22H-bwrap
error: Cannot build '/nix/store/d4n2j40xyfb3j870lj0166ga1gvswmax-bitscope-dso-2.8.FE22H.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/xpwy6kxmjsnv1xc6ksimyiv04a74235c-bitscope-dso-2.8.FE22H
error: Cannot build '/nix/store/8spq4fzg1dshpd3pbdndb86gaa4jjlk5-bitscope-logic_1.2.FC20C_amd64.deb.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/xk83s13rs6vi0094cdfp5l3mm9014s8j-bitscope-logic_1.2.FC20C_amd64.deb
       Last 17 log lines:
       > structuredAttrs is enabled
       >
       > trying http://bitscope.com/download/files/bitscope-logic_1.2.FC20C_amd64.deb
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0           02:14              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 134723 ms: Could not connect to server
       > Warning: Problem : timeout. Will retry in 1 second. 3 retries left.
       >   0      0   0      0   0      0      0      0           02:13              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 134158 ms: Could not connect to server
       > Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
       >   0      0   0      0   0      0      0      0           02:12              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 133157 ms: Could not connect to server
       > Warning: Problem : timeout. Will retry in 4 seconds. 1 retry left.
       >   0      0   0      0   0      0      0      0           02:14              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 135253 ms: Could not connect to server
       > error: cannot download bitscope-logic_1.2.FC20C_amd64.deb from any mirror
       For full logs, run:
         nix log /nix/store/8spq4fzg1dshpd3pbdndb86gaa4jjlk5-bitscope-logic_1.2.FC20C_amd64.deb.drv
bitscope-console_1.0.FK29A_amd64.deb> building '/nix/store/qyv1sgi94p834z5lag7vqhh4jfigaw28-bitscope-console_1.0.FK29A_amd64.deb.drv'
error: Cannot build '/nix/store/4cv6dwm6hkqvyiz6q71xa4ppwyw45h2s-bitscope-logic-1.2.FC20C.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/d4zz3gz8y5s7r689x3b1ssss9nzdxxpc-bitscope-logic-1.2.FC20C
error: Cannot build '/nix/store/ivcppwwvdx05wj9qljjk9m1y7dlf0sn7-bitscope-logic-1.2.FC20C-init.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/h05x4mwsdhibqinc6ajdbgahaw5wzxif-bitscope-logic-1.2.FC20C-init
error: Cannot build '/nix/store/756d7mj5ssqi036f98j62l71qk5w7nhm-bitscope-logic-1.2.FC20C-bwrap.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/87kpb23lw8pk9lzq9pbgny827nks52zb-bitscope-logic-1.2.FC20C-bwrap
error: Cannot build '/nix/store/ljclc05jk3pfpaspzpmpzz0vh00ny384-bitscope-logic-1.2.FC20C.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/2iqydyrfp4rxfscp497yrzd2z2cmqkpb-bitscope-logic-1.2.FC20C
bitscope-chart_2.0.FK22M_amd64.deb> structuredAttrs is enabled
bitscope-console_1.0.FK29A_amd64.deb> structuredAttrs is enabled
bitscope-chart_2.0.FK22M_amd64.deb> 
bitscope-chart_2.0.FK22M_amd64.deb> trying http://bitscope.com/download/files/bitscope-chart_2.0.FK22M_amd64.deb
bitscope-chart_2.0.FK22M_amd64.deb>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
bitscope-chart_2.0.FK22M_amd64.deb>                                  Dload  Upload  Total   Spent   Left   Speed
bitscope-console_1.0.FK29A_amd64.deb> 
bitscope-console_1.0.FK29A_amd64.deb> trying http://bitscope.com/download/files/bitscope-console_1.0.FK29A_amd64.deb
bitscope-console_1.0.FK29A_amd64.deb>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
bitscope-console_1.0.FK29A_amd64.deb>                                  Dload  Upload  Total   Spent   Left   Speed
bitscope-chart_2.0.FK22M_amd64.deb>   0      0   0      0   0      0      0      0           02:14              0
bitscope-chart_2.0.FK22M_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 134711 ms: Could not connect to server
bitscope-chart_2.0.FK22M_amd64.deb> Warning: Problem : timeout. Will retry in 1 second. 3 retries left.
bitscope-console_1.0.FK29A_amd64.deb>   0      0   0      0   0      0      0      0           02:14              0
bitscope-console_1.0.FK29A_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 134688 ms: Could not connect to server
bitscope-console_1.0.FK29A_amd64.deb> Warning: Problem : timeout. Will retry in 1 second. 3 retries left.
┏━ 57 Errors: 
bitscope-chart_2.0.FK22M_amd64.deb>   0      0   0      0   0      0      0      0           02:13              0
bitscope-console_1.0.FK29A_amd64.deb>   0      0   0      0   0      0      0      0           02:13              0
bitscope-console_1.0.FK29A_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 134159 ms: Could not connect to server
bitscope-console_1.0.FK29A_amd64.deb> Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
bitscope-chart_2.0.FK22M_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 134159 ms: Could not connect to server
bitscope-chart_2.0.FK22M_amd64.deb> Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
bitscope-chart_2.0.FK22M_amd64.deb>   0      0   0      0   0      0      0      0           02:12              0
bitscope-console_1.0.FK29A_amd64.deb>   0      0   0      0   0      0      0      0           02:12              0
bitscope-chart_2.0.FK22M_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 133159 ms: Could not connect to server
bitscope-chart_2.0.FK22M_amd64.deb> Warning: Problem : timeout. Will retry in 4 seconds. 1 retry left.
bitscope-console_1.0.FK29A_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 133158 ms: Could not connect to server
bitscope-console_1.0.FK29A_amd64.deb> Warning: Problem : timeout. Will retry in 4 seconds. 1 retry left.
bitscope-chart_2.0.FK22M_amd64.deb>   0      0   0      0   0      0      0      0           02:15              0
bitscope-console_1.0.FK29A_amd64.deb>   0      0   0      0   0      0      0      0           02:15              0
bitscope-chart_2.0.FK22M_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 135255 ms: Could not connect to server
bitscope-console_1.0.FK29A_amd64.deb> curl: (28) Failed to connect to bitscope.com port 80 after 135252 ms: Could not connect to server
bitscope-chart_2.0.FK22M_amd64.deb> error: cannot download bitscope-chart_2.0.FK22M_amd64.deb from any mirror
error: Cannot build '/nix/store/khicras6dyigwkwjhsw5vgr6a9wqabdy-bitscope-chart_2.0.FK22M_amd64.deb.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/wgpjqbhjd88pp8b8c88bb200glrwz9nx-bitscope-chart_2.0.FK22M_amd64.deb
       Last 17 log lines:
       > structuredAttrs is enabled
       >
       > trying http://bitscope.com/download/files/bitscope-chart_2.0.FK22M_amd64.deb
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0           02:14              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 134711 ms: Could not connect to server
       > Warning: Problem : timeout. Will retry in 1 second. 3 retries left.
       >   0      0   0      0   0      0      0      0           02:13              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 134159 ms: Could not connect to server
       > Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
       >   0      0   0      0   0      0      0      0           02:12              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 133159 ms: Could not connect to server
       > Warning: Problem : timeout. Will retry in 4 seconds. 1 retry left.
       >   0      0   0      0   0      0      0      0           02:15              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 135255 ms: Could not connect to server
       > error: cannot download bitscope-chart_2.0.FK22M_amd64.deb from any mirror
       For full logs, run:
         nix log /nix/store/khicras6dyigwkwjhsw5vgr6a9wqabdy-bitscope-chart_2.0.FK22M_amd64.deb.drv
CiscoPacketTracer_900_Ubuntu_64bit.deb> building '/nix/store/lah3aiakgvsh7pv08jsb26h044r39wdy-CiscoPacketTracer_900_Ubuntu_64bit.deb.drv'
error: Cannot build '/nix/store/043jpwf0c4b5j4w3acpa6fk83alcd8jf-bitscope-chart-2.0.FK22M.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4bmiw5pv4n1hg0mggg84csbgqydr9d0n-bitscope-chart-2.0.FK22M
error: Cannot build '/nix/store/papyv0yd732xlakrxhhs0f97v7613xkd-bitscope-chart-2.0.FK22M-init.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/f67jp24zkfpg2ddljvr3579xfal8swrk-bitscope-chart-2.0.FK22M-init
error: Cannot build '/nix/store/dacq670g19xv6yc21x0q5ckcw4i6cyah-bitscope-chart-2.0.FK22M-bwrap.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9559gr0ib29ms121yv5c2d8hk8dak5zd-bitscope-chart-2.0.FK22M-bwrap
error: Cannot build '/nix/store/9xlk54sbjal7p8c6qwdxkgmm845w8xa9-bitscope-chart-2.0.FK22M.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/d2gxpgs3wgdrz5hkc3dmizn40a0lndap-bitscope-chart-2.0.FK22M
bitscope-console_1.0.FK29A_amd64.deb> error: cannot download bitscope-console_1.0.FK29A_amd64.deb from any mirror
error: Cannot build '/nix/store/qyv1sgi94p834z5lag7vqhh4jfigaw28-bitscope-console_1.0.FK29A_amd64.deb.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/dwn2106dgvnr8xa749gjlkhsq3j3lmwb-bitscope-console_1.0.FK29A_amd64.deb
       Last 17 log lines:
       > structuredAttrs is enabled
       >
       > trying http://bitscope.com/download/files/bitscope-console_1.0.FK29A_amd64.deb
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0           02:14              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 134688 ms: Could not connect to server
       > Warning: Problem : timeout. Will retry in 1 second. 3 retries left.
       >   0      0   0      0   0      0      0      0           02:13              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 134159 ms: Could not connect to server
       > Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
       >   0      0   0      0   0      0      0      0           02:12              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 133158 ms: Could not connect to server
       > Warning: Problem : timeout. Will retry in 4 seconds. 1 retry left.
       >   0      0   0      0   0      0      0      0           02:15              0
       > curl: (28) Failed to connect to bitscope.com port 80 after 135252 ms: Could not connect to server
       > error: cannot download bitscope-console_1.0.FK29A_amd64.deb from any mirror
       For full logs, run:
         nix log /nix/store/qyv1sgi94p834z5lag7vqhh4jfigaw28-bitscope-console_1.0.FK29A_amd64.deb.drv
error: Cannot build '/nix/store/wd989h5y6lmz0xbzvxxnj8vbii95cf16-bitscope-console-1.0.FK29A.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jy1g6ng2nhsibd9485vygzlaffma8idj-bitscope-console-1.0.FK29A
error: Cannot build '/nix/store/n56hskhwpl3qn01ns9ahkfmd43i9b9dh-bitscope-console-1.0.FK29A-init.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hhwizmqch17lavfzsk52qhkgbcq1j7ka-bitscope-console-1.0.FK29A-init
error: Cannot build '/nix/store/7as3r0g11kfjqmhb25xh9z2ma809r6pj-bitscope-console-1.0.FK29A-bwrap.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ra0j5ssvk6j90x43q46y8kds548df9ic-bitscope-console-1.0.FK29A-bwrap
error: Cannot build '/nix/store/n9ih73ahsw2jlks4kv2czi6ay25jsymz-bitscope-console-1.0.FK29A.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/ilpr2svpskjmskhlgmbgyb9l3g2x9af3-bitscope-console-1.0.FK29A
CiscoPacketTracer_900_Ubuntu_64bit.deb> Unfortunately, we cannot download file CiscoPacketTracer_900_Ubuntu_64bit.deb automatically.
CiscoPacketTracer_900_Ubuntu_64bit.deb> Please go to https://www.netacad.com/resources/lab-downloads to download it yourself, and add it to the Nix store
CiscoPacketTracer_900_Ubuntu_64bit.deb> using either
CiscoPacketTracer_900_Ubuntu_64bit.deb>   nix-store --add-fixed sha256 CiscoPacketTracer_900_Ubuntu_64bit.deb
CiscoPacketTracer_900_Ubuntu_64bit.deb> or
CiscoPacketTracer_900_Ubuntu_64bit.deb>   nix-prefetch-url --type sha256 file:///path/to/CiscoPacketTracer_900_Ubuntu_64bit.deb
error: Cannot build '/nix/store/lah3aiakgvsh7pv08jsb26h044r39wdy-CiscoPacketTracer_900_Ubuntu_64bit.deb.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/xf1gznawh9g8g3jz42dxicjy05jimjb2-CiscoPacketTracer_900_Ubuntu_64bit.deb
       Last 6 log lines:
       > Unfortunately, we cannot download file CiscoPacketTracer_900_Ubuntu_64bit.deb automatically.
       > Please go to https://www.netacad.com/resources/lab-downloads to download it yourself, and add it to the Nix store
       > using either
       >   nix-store --add-fixed sha256 CiscoPacketTracer_900_Ubuntu_64bit.deb
       > or
       >   nix-prefetch-url --type sha256 file:///path/to/CiscoPacketTracer_900_Ubuntu_64bit.deb
       For full logs, run:
         nix log /nix/store/lah3aiakgvsh7pv08jsb26h044r39wdy-CiscoPacketTracer_900_Ubuntu_64bit.deb.drv
error: Cannot build '/nix/store/ylx43d3z32aan7ndrlffsn4srrqfayg9-cisco-packet-tracer-appimage-9.0.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4ngll0ls5zdpmjvzyh63mxs9ky03abns-cisco-packet-tracer-appimage-9.0.0
error: Cannot build '/nix/store/18dwy9zdrkhqsf3kl0ym3cbsi9gw5hlf-cisco-packet-tracer-9.0.0-extracted.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/sxffq2f48kg2bgd99sd4yinmcciqk68f-cisco-packet-tracer-9.0.0-extracted
error: Cannot build '/nix/store/iy22bcwajk17k50xc1k6jwm7hjmaf3vl-cisco-packet-tracer-9.0.0-init.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/c331g5fmydy10ij6w1x2ijizwxz6s605-cisco-packet-tracer-9.0.0-init
error: Cannot build '/nix/store/7h3fbf7zi5nzhzxy19mnx3mrmncwr397-cisco-packet-tracer-9.0.0-bwrap.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/vvkd5498kg7br7dsz3sbphw3gkv34xbd-cisco-packet-tracer-9.0.0-bwrap
error: Cannot build '/nix/store/arw57nl3j9xgln6dah945h872k1pawi3-cisco-packet-tracer-9.0.0.drv'.
       Reason: 3 dependencies failed.
       Output paths:
         /nix/store/g1m2js1zkiphs03by1f3bivpns6fcr9a-cisco-packet-tracer-9.0.0
error: Cannot build '/nix/store/1rx64j7y6bnqf1y76963g0mrp9dv9as7-env.drv'.
       Reason: 14 dependencies failed.
       Output paths:
         /nix/store/95srwf4k5i4nq2xv3nyhngpg5j242bgi-env
error: Cannot build '/nix/store/8flr63x3b415xf133ddkqnmxy067viqr-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/p8m5nqmc0cc0hhw5m3rmcppg7nyzphsv-review-shell
```
