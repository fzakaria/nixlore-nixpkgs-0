From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: support cross compilation
Date: Mon, 19 Jan 2026 10:47:03 +0000
Message-ID: <447041.c3767675664@nixpkgs.nixlore.dev>
In-Reply-To: <447041@nixpkgs.nixlore.dev>
References: <447041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447041#issuecomment-3767675664
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there,

I'm too interested in cross compiling qt6 apps, and I haven't experienced any substantial failures when cross building `qt6.qtbase`. I did notice though that a cross build of `qt6.qtbase` pulls in `buildPackages.qt6.qtbase`:

```
$ nix why-depends --precise --all -f. pkgsCross.armv7l-hf-multiplatform.qt6.qtbase qt6.qtbase
/i5zzrmq85zgb1j99h1cnymx6dfmpff1j-qtbase-armv7l-unknown-linux-gnueabihf-6.10.1
└───bin/qmake: …pt_dir_path"; pwd)`../nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/bin/qmake6 -qtcon…
    bin/qmake6: …pt_dir_path"; pwd)`../nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/bin/qmake6 -qtcon…
    bin/qtpaths: …pt_dir_path"; pwd)`../nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/bin/qtpaths6 -qtc…
    bin/qtpaths6: …pt_dir_path"; pwd)`../nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/bin/qtpaths6 -qtc…
    bin/target_qt.conf: …ttings=etc/xdg.HostPrefix=../../jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1.HostBinaries=bin.…
    lib/cmake/Qt6/Qt6Dependencies.cmake: …nitial_qt_host_path "/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1").set(__qt_platfo…
    → /jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1
```

In https://github.com/NixOS/nixpkgs/pull/481338 , I'm trying to use the `$dev` output to avoid this issue:

```
$ nix why-depends --all --precise -f. pkgsCross.armv7l-hf-multiplatform.{qt6.qtbase,buildPackages.pkg-config.out}
/i5zzrmq85zgb1j99h1cnymx6dfmpff1j-qtbase-armv7l-unknown-linux-gnueabihf-6.10.1
└───mkspecs/qmodule.pri: …_CONFIG_EXECUTABLE = /nix/store/51sjl16b30wi14wmfa326lh56zpd08g9-armv7l-unknown-linux-gnueabihf-…
    → /51sjl16b30wi14wmfa326lh56zpd08g9-armv7l-unknown-linux-gnueabihf-pkg-config-wrapper-0.29.2
```

So maybe the motivation of this PR should be rephrased?
