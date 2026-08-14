From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.oxygen: oxygen-demo5 crashes
Date: Fri, 14 Aug 2026 01:56:31 +0000
Message-ID: <552327.c5288523540@nixpkgs.nixlore.dev>
In-Reply-To: <552327@nixpkgs.nixlore.dev>
References: <552327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552327#issuecomment-5288523540
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, can reproduce locally
```
ldd /nix/store/k56rjqjr1nws42vbv168vxjd8xxrm320-oxygen-6.7.4-qt5/lib/qt-5.15.19/plugins/styles/oxygen5.so | grep liboxygen
        liboxygenstyle5.so.6 => not found
```
And the plugin doesn't have its own lib directory in RPATH indeed
```
readelf -d /nix/store/k56rjqjr1nws42vbv168vxjd8xxrm320-oxygen-6.7.4-qt5/lib/qt-5.15.19/plugins/styles/oxygen5.so | grep runpath
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/4abrr6dgx5jh4s8x5qiwg46w1qyqds64-qtdeclarative-5.15.19/lib:/nix/store/0pj2nplxh39s2q0v6n5ddwyah295bcla-frameworkintegration-5.116.0/lib:/nix/store/la3xi8haffpg4csaldqbd9bgrjz9539w-qtbase-5.15.19/lib:/nix/store/pa0mg5mmjj3dav5s46gidw2wky3lw6b0-kwindowsystem-5.116.0/lib:/nix/store/jna6h40z3wnmz6w0cb4ssr0wk6fk14nk-kconfigwidgets-5.116.0/lib:/nix/store/c3wswr6qcbb460j8ywq1xzrmp5vpqy9p-kguiaddons-5.116.0/lib:/nix/store/ccd31f2ikh4zqsks5g6fjym4fkhqy64z-qtx11extras-5.15.19/lib:/nix/store/h74j099vxc38psb4pim2varhvh5vw8h7-kwidgetsaddons-5.116.0/lib:/nix/store/wr8lh5l1md2pwfxhfxpkmq5ywkpk9z6y-kconfig-5.116.0/lib:/nix/store/v7p1lkmrfim9mhsmxg5j77s56q4snv3h-kcodecs-5.116.0/lib:/nix/store/3zpx8zlpb6pkm89wsbii3g80yj486drb-kauth-5.116.0/lib:/nix/store/d6ss0gzcs1am6sjj169ggj9wm2ywqak4-kcoreaddons-5.116.0/lib:/nix/store/6f2h1w0lr8kvj442cj3m756dgh323h06-libx11-1.8.13/lib:/nix/store/im7lyg00c4g3fh0pm6gamlyhr374634d-libxcb-1.17.0/lib:/nix/store/qqiqd3ah10x8hzsif4j1y4xc1miw23nx-glibc-2.42-67/lib:/nix/store/w2nk3f7prwzpm6h13rfxh8lh46yfdysj-gcc-15.3.0-lib/lib]
```
