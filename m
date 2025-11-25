From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cosmic-comp: crash durring startup
Date: Tue, 25 Nov 2025 14:22:48 +0000
Message-ID: <464392.c3575900457@nixpkgs.nixlore.dev>
In-Reply-To: <464392@nixpkgs.nixlore.dev>
References: <464392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464392#issuecomment-3575900457
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the library runpath of cosmic-comp (`.cosmic-comp-wrapped`) on my checkout (last unstable, `25.11.20251117.89c2b23`):

> /nix/store/swjhi222w4k39v9qnrdpc81cy48xrry3-systemd-minimal-libs-258.1/lib:/nix/store/c63nhm2hpaly5rqszlr7v1n0l59bw96a-libdisplay-info-0.2.0/lib:/nix/store/c6bvfx2ifjh148lgssyz61j14ba0rdms-mesa-libgbm-25.1.0/lib:/nix/store/zwxqzsrwixj7y856aj0zj7nn2h30kzgc-seatd-0.9.1/lib:/nix/store/lgrb82lslvxgcv01dvxxqx6cjc3l3qdy-libglvnd-1.7.0/lib:/nix/store/33aq75hil456jsrm499mk9xs52gvm2hw-libxkbcommon-1.11.0/lib:/nix/store/rg7xk1jnf4i5sqn55s8x846mgp656lg9-libx11-1.8.12/lib:/nix/store/6gmsq848srwpqyngpnj0skg79vvf7dgw-libxcursor-1.2.3/lib:/nix/store/9fq4vmzjnq057mv3qh2khr7453sxmiax-libxi-1.8.2/lib:/nix/store/5cppx2vklr4sdb64ncr5pc560b1l889m-libxcb-1.17.0/lib:/nix/store/8b3xyfagi3cbb78386n33fa3l7w4jys4-wayland-1.24.0/lib:/nix/store/dmqbn2cmgq6b6p514a994dlsibkzbqsn-vulkan-loader-1.4.328.0/lib:/nix/store/c87hq2xwv305wilyrfk9yr7xfr3s6y9f-libinput-1.29.2/lib:/nix/store/6cpm4c516bsh6ya089n41djnlwmdjlw5-pixman-0.46.4/lib:/nix/store/rcp9sdrrq8sfxkm5zdykglx7hd2gzbfy-glibc-2.40-66/lib:/nix/store/fly29nz0gwiww48y76myy0mimv12wz5w-gcc-14.3.0-lib/lib


This is the library runpath on master:

> /nix/store/q5fmjr9s9968bkv5bm3al5517x27bm19-systemd-minimal-libs-258.2/lib:/nix/store/8jdx9631lfk6y0k1ahp7v19nl6z80p1z-libdisplay-info-0.2.0/lib:/nix/store/pw8v6hlrg7lz2d3x115x3zy80bbhx1x9-mesa-libgbm-25.1.0/lib:/nix/store/pdg4d4h6pq8kg7s898nnlzm6sxdw42lq-seatd-0.9.1/lib:/nix/store/bhmkfqa9b9sakim9zan85ylsgam03b0x-libxkbcommon-1.11.0/lib:/nix/store/zv7jdwm1mk54q39rmnz65kmkh5fb72f6-libinput-1.29.2/lib:/nix/store/pw03xfrnb6a7nz6ivq6jijsx0n52afnp-pixman-0.46.4/lib:/nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib:/nix/store/xm08aqdd7pxcdhm0ak6aqb1v7hw5q6ri-gcc-14.3.0-lib/lib


`/nix/store/lgrb82lslvxgcv01dvxxqx6cjc3l3qdy-libglvnd-1.7.0/lib` contains `libEGL.so.1`, which is missing from the second runpath.

_But why?_
