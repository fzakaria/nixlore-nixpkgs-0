From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: properly skip gettext on musl
Date: Mon, 05 Oct 2026 14:29:18 +0000
Message-ID: <569476.c5996544970@nixpkgs.nixlore.dev>
In-Reply-To: <569476@nixpkgs.nixlore.dev>
References: <569476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569476#issuecomment-5996544970
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@me-and Pushed the commit that includes the discussed `withGettext` parameter. I also took the liberty to drop `nlsSupport`, if that's okay, since its only use in the package was to set `NO_GETTEXT=1`. My understanding is that it's no longer necessary with the new parameter. 

I also built `gitMinimal` for comparison on `glibc` without gettext. By the report, the difference is about 40MiB.
```Nix
[jagerroni@necomac:~/nixpkgs-me]$ nix path-info -rSh /nix/store/27fbarvy4dxx301dfrknqkmyvz8chyqy-git-minimal-2.55.0
/nix/store/ficwc08a9q1rigvr4jv9l3xsvmx3yfqn-xgcc-16.2.0-libgcc                     	 150.2 KiB
/nix/store/d3xvwgga6f7mchrbvc77g3gap2yw1pd4-libunistring-1.4.2                     	   2.0 MiB
/nix/store/gxljc46qyjqzvhrnf5wk5ypyg73qv84n-libidn2-2.3.8                          	   2.4 MiB
/nix/store/hx9wvdx2l59iahwf9nmrx7rwkm6cymgs-glibc-2.44-25                          	  47.3 MiB
/nix/store/2jk00rxplr3qjmjl2q46l7izbf8gxcs6-gnused-4.10                            	  48.0 MiB
/nix/store/2s0fgkjxiy4lh5w3iy8pjld2h3b88kza-zlib-ng-2.3.3                          	  47.5 MiB
/nix/store/rcdkdkync4pgcdk38sxd6q7mkahp2861-pcre2-10.48                            	  49.2 MiB
/nix/store/82643wb56lminz3a4b6gk92d2g4ydwks-gnugrep-3.12                           	  50.1 MiB
/nix/store/2yvsxc147p0zgmb0fz701svp4ss7m3am-nghttp3-1.17.0                         	  47.5 MiB
/nix/store/bylbi6s4mq0gxrw4fwawbhw3ffzhpllf-gcc-16.2.0-libgcc                      	 150.4 KiB
/nix/store/na9inwswsrgxxqpqrz3ms78qn7pyxg44-gcc-16.2.0-lib                         	  57.1 MiB
/nix/store/37pj113a0sm14a3c8mymvfrm6msfcy82-zstd-1.5.7                             	  58.3 MiB
/nix/store/6pv315yv0ccxd5h26zhj0i6mgn7q3brj-nghttp2-1.70.0-lib                     	  47.5 MiB
/nix/store/db07pw9avlwysb3v68cfp9cijg2mmfns-openssl-3.5.8                          	  56.1 MiB
/nix/store/cj6f94005924dcq8says7xgrmydfwzif-ngtcp2-1.23.0                          	  56.6 MiB
/nix/store/7d907izyink96xhqazkbw4wicvgkm76c-zlib-1.3.2                             	  47.4 MiB
/nix/store/d5ysi0fjqfajxn4frhsrhannm5p93kjj-libssh2-1.11.1                         	  56.5 MiB
/nix/store/gg00qwxck8ddxr98x2yizdsw8m540p42-brotli-1.2.0-lib                       	  48.4 MiB
/nix/store/nw0d09yavkym519xh5cyizds4wihanvm-publicsuffix-list-0-unstable-2026-09-02	 330.4 KiB
/nix/store/ibj9znh6k4nz4641yrfcgz9h1b27i7xr-libpsl-0.21.5                          	  47.8 MiB
/nix/store/6bl951wf1sykz4ldf34v3mqykc7dw5db-keyutils-1.6.3-lib                     	  47.4 MiB
/nix/store/kivcwv9nzmjpjq5qdaq7xd836cq34p22-krb5-1.22.2-lib                        	  59.4 MiB
/nix/store/d05khq8gbpqw7ykgnjg8qixqyfa1idj5-curl-8.22.0                            	  74.8 MiB
/nix/store/75w7w1lclaylyr85sg8865hwsanvhz2h-attr-2.6.0                             	  47.4 MiB
/nix/store/dbg80gl4h1ykn150lnslbs2jf8nb6sip-acl-2.4.0                              	  47.5 MiB
/nix/store/qn78wss6bq6rhdwba0j8dsgzi64prnwj-gmp-with-cxx-6.3.0                     	  57.8 MiB
/nix/store/dq1apsyiah48nmc4n45dpwc33k887hdn-coreutils-9.11                         	  59.7 MiB
/nix/store/mwhkh9l5j5z6mkk83k22rjhx6lxgqh85-bash-5.3p15                            	  51.1 MiB
/nix/store/n7yllvdnm8p1g85b1g0rfc9dicgs0rhp-expat-2.8.5                            	  47.6 MiB
/nix/store/5l2pjvrbxby6yrl2k3g07sp28j2bxrzv-ncurses-6.6                            	  51.4 MiB
/nix/store/4av0n5zs4n8vk5allf6s4lig68crwl92-readline-8.3p3                         	  51.9 MiB
/nix/store/wgxz9zr5a70v52nkqinbarf56f1c5jsi-bash-interactive-5.3p15                	  61.0 MiB
/nix/store/27fbarvy4dxx301dfrknqkmyvz8chyqy-git-minimal-2.55.0                     	 138.7 MiB
```
