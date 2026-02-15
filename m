From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] treewide: move env variable(s) into env for structuredAttrs (F-G)
Date: Sun, 15 Feb 2026 21:29:00 +0000
Message-ID: <490354.c3905217876@nixpkgs.nixlore.dev>
In-Reply-To: <490354@nixpkgs.nixlore.dev>
References: <490354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490354#issuecomment-3905217876
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, could you provide some example output? I don't have access to darwin for testing and I have no idea what is going on with those tests.

This is apparently not a regression. Those items fail on `master` too:
```
❯ nix-build --system aarch64-darwin -A tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-all-broken-symlinks-absolute
these 2 derivations will be built:
  /nix/store/yhy8cww99k8p98cki8dyq5w462ffrkpi-fail-all-broken-symlinks-absolute-inner.drv
  /nix/store/6nb0xywjdrs109bvpiw3jkr1jinpwmx3-fail-all-broken-symlinks-absolute.drv
building '/nix/store/yhy8cww99k8p98cki8dyq5w462ffrkpi-fail-all-broken-symlinks-absolute-inner.drv' on 'ssh://gaetan@91.224.148.58'...
copying 0 paths...
copying 1 paths...
copying path '/nix/store/wiis76m3kq2mx5m365y0hz4wj5m4j4bg-fail-all-broken-symlinks-absolute-inner' from 'ssh://gaetan@91.224.148.58'...
error: filesystem error: in read_symlink: Permission denied ["/nix/store/wiis76m3kq2mx5m365y0hz4wj5m4j4bg-fail-all-broken-symlinks-absolute-inner/unreadable-symlink"]
error: unexpected end-of-file
error: Cannot build '/nix/store/yhy8cww99k8p98cki8dyq5w462ffrkpi-fail-all-broken-symlinks-absolute-inner.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/wiis76m3kq2mx5m365y0hz4wj5m4j4bg-fail-all-broken-symlinks-absolute-inner
       Last 1 log lines:
       > error: filesystem error: in read_symlink: Permission denied ["/nix/store/wiis76m3kq2mx5m365y0hz4wj5m4j4bg-fail-all-broken-symlinks-absolute-inner/unreadable-symlink"]
       For full logs, run:
         nix log /nix/store/yhy8cww99k8p98cki8dyq5w462ffrkpi-fail-all-broken-symlinks-absolute-inner.drv
```
