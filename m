From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] systemd: new musl patchset for 258
Date: Sun, 12 Oct 2025 20:14:38 +0000
Message-ID: <451274.c3395315750@nixpkgs.nixlore.dev>
In-Reply-To: <451274@nixpkgs.nixlore.dev>
References: <451274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451274#issuecomment-3395315750
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though I've tested it as working okay independently, this needs https://github.com/NixOS/nixpkgs/pull/451338 before it will build successfully
```
$ nix build --file /nix/store/bxll9q6z4xmszvr2fbqmg38ipyx8c73w-nixpkgs-review-3.5.1/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/matthew/.cache/nixpkgs-review/pr-451274-2/nixpkgs nixpkgs-overlays=/tmp/nix-shell-4123571-1675218669/tmp3hhu3h91' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system aarch64-linux --argstr nixpkgs-path /home/matthew/.cache/nixpkgs-review/pr-451274-2/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-4123571-1675218669/tmpkr7l8r05.nix --argstr attrs-path /home/matthew/.cache/nixpkgs-review/pr-451274-2/attrs.nix
error: Cannot build '/nix/store/czsmpkisn8jzspn17gqhafziks7si9iw-iproute2-6.17.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/65x6619l5dbw4n8nypzhbcmmxkmg1zkx-iproute2-6.17.0-scripts
         /nix/store/7gprxj3hq2y04rdkb2iza01vh4mfj2vy-iproute2-6.17.0
         /nix/store/hjq4kng9m7k2i7w3y4pdvm2xmwg1mmak-iproute2-6.17.0-dev
       Last 25 log lines:
       > /nix/store/p6xsnza312a09bbs7vka0mwy6gai7174-musl-1.2.5-dev/include/netinet/in.h:23:8: error: redefinition of ‘struct in6_addr’
       >    23 | struct in6_addr {
       >       |        ^~~~~~~~
       > In file included from ../include/uapi/linux/if_bridge.h:19,
       >                  from ../include/bridge.h:5,
       >                  from bridge.c:5:
       > ../include/uapi/linux/in6.h:33:8: note: originally defined here
       >    33 | struct in6_addr {
       >       |        ^~~~~~~~
       > /nix/store/p6xsnza312a09bbs7vka0mwy6gai7174-musl-1.2.5-dev/include/netinet/in.h:34:8: error: redefinition of ‘struct sockaddr_in6’
       >    34 | struct sockaddr_in6 {
       >       |        ^~~~~~~~~~~~
       > ../include/uapi/linux/in6.h:50:8: note: originally defined here
       >    50 | struct sockaddr_in6 {
       >       |        ^~~~~~~~~~~~
       > /nix/store/p6xsnza312a09bbs7vka0mwy6gai7174-musl-1.2.5-dev/include/netinet/in.h:42:8: error: redefinition of ‘struct ipv6_mreq’
       >    42 | struct ipv6_mreq {
       >       |        ^~~~~~~~~
       > ../include/uapi/linux/in6.h:60:8: note: originally defined here
       >    60 | struct ipv6_mreq {
       >       |        ^~~~~~~~~
       >     CC       ax25_ntop.o
       > make[1]: *** [../config.mk:49: bridge.o] Error 1
       > make[1]: *** Waiting for unfinished jobs....
       > make: *** [Makefile:81: all] Error 2
       For full logs, run:
         nix log /nix/store/czsmpkisn8jzspn17gqhafziks7si9iw-iproute2-6.17.0.drv
error: Cannot build '/nix/store/n8ri17h6rhj57wamcd5dx6867msi644k-tpm2-tss-4.1.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/md76frp1sli0s7n43wps0q1l1f9jqkxm-tpm2-tss-4.1.3-man
         /nix/store/qm0dhvk5n545mfwks8brdi6dy5p4js99-tpm2-tss-4.1.3-dev
         /nix/store/whbrw1qybpyd0xv92lqjrydnrh1kgv1d-tpm2-tss-4.1.3
error: Cannot build '/nix/store/m3fp7kr4cvrmk39in4hfk94ayvnmzyp0-systemd-258.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/48s42gajk87rnqb5ys4djqk9v4nv7h4d-systemd-258-man
         /nix/store/6nnkps7mra4pvclh7zgj49rqpk6p8jry-systemd-258
         /nix/store/7r42023l118plmw7gk2qm2iv6fw47v6h-systemd-258-debug
         /nix/store/ir3swryzkb9xh7kmqwjzaw8pzvx3m1by-systemd-258-dev
error: Cannot build '/nix/store/w5166ns28daw8x2hx6yijl424mkfapif-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4np9949m796ks8y3hg29fc6lrpg5i6l0-review-shell
```
