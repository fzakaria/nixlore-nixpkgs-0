From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux-7.3-modules
Date: Sat, 24 Oct 2026 19:15:04 +0000
Message-ID: <578000.c6388414553@nixpkgs.nixlore.dev>
In-Reply-To: <578000@nixpkgs.nixlore.dev>
References: <578000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578000#issuecomment-6388414553
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sorta fixes this Issue!... but creates a new one x-]

```nix
              ({ ... }:
              {
                nixpkgs.overlays = [
                  (_final: prev_overlays: {
                    linuxPackages_latest = prev_overlays.linuxPackages_latest.extend (_final: prev_linuxPackages: {
                      v4l2loopback = prev_linuxPackages.v4l2loopback.overrideAttrs (_old: {
                        preBuild = "";
                        installFlags = [
                          "DEPMOD=true"
                          "INSTALL_MOD_PATH=${placeholder "out"}"
                        ];
                      });
                    });
                  })
                ];
              })
```

I've added above to the `modules` list, because I'm on `nixpkgs-unstable` and currently those changes are in `master`

This builds!...  Provided I remove the following configs that work around https://github.com/NixOS/nixpkgs/pull/560635 PR pending approval;

```nix
{
  config,
  ...
}:
let
  nixpkgs_xtables-addons = import /home/s0ands0/git/hub/NixOS/nixpkgs/wt/xtables-addons { };

  xtables-addons = nixpkgs_xtables-addons.xtables-addons.override {
    kernel = config.boot.kernelPackages.kernel;
  };

  iptables = nixpkgs_xtables-addons.iptables.override {
    inherit xtables-addons;
    xtablesAddons = true;
  };
in
{
  networking.firewall = {
    enable = true;
    package = iptables;
  };

  boot.extraModulePackages = [
    xtables-addons
  ];

  boot.kernelModules = [
    "xt_TARPIT"
    # ...
  ];
}
```

So either I've got some more skill issues, or we can expect more Kernel module related Issues to be opened

In case future readers end up here via various web-searches, here are the errors that `xtables-addons` now be popping;

```
structuredAttrs is enabled
created 185 symlinks in user environment
structuredAttrs is enabled
kernel version is 7.3.0
cat: updates/xt_condition.ko.cer: No such file or directory
cat: updates/xt_TARPIT.ko.cer: No such file or directory
cat: updates/xt_SYSRQ.ko.cer: No such file or directory
cat: updates/xt_lscan.ko.cer: No such file or directory
cat: updates/xt_quota2.ko.cer: No such file or directory
cat: updates/xt_psd.ko.cer: No such file or directory
cat: updates/xt_DHCPMAC.ko.cer: No such file or directory
cat: updates/pknock/xt_pknock.ko.cer: No such file or directory
cat: updates/xt_ipp2p.ko.cer: No such file or directory
cat: updates/xt_ECHO.ko.cer: No such file or directory
cat: updates/xt_PROTO.ko.cer: No such file or directory
cat: updates/xt_LOGMARK.ko.cer: No such file or directory
cat: updates/xt_CHAOS.ko.cer: No such file or directory
cat: updates/xt_DELUDE.ko.cer: No such file or directory
cat: updates/xt_ipv4options.ko.cer: No such file or directory
cat: updates/xt_fuzzy.ko.cer: No such file or directory
cat: updates/xt_length2.ko.cer: No such file or directory
cat: updates/xt_DNETMAP.ko.cer: No such file or directory
cat: updates/xt_asn.ko.cer: No such file or directory
cat: updates/xt_iface.ko.cer: No such file or directory
cat: updates/ACCOUNT/xt_ACCOUNT.ko.cer: No such file or directory
cat: updates/xt_IPMARK.ko.cer: No such file or directory
cat: updates/xt_geoip.ko.cer: No such file or directory
```
