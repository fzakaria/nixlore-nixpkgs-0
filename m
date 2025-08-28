From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: PDM
Date: Thu, 28 Aug 2025 09:58:36 +0000
Message-ID: <437510.c3232816473@nixpkgs.nixlore.dev>
In-Reply-To: <437510@nixpkgs.nixlore.dev>
References: <437510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437510#issuecomment-3232816473
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[EDIT: It was just reported in a separate issue eventually: https://github.com/NixOS/nixpkgs/issues/437865 ]

Hey hello, I this insecure dependency also exists on `jellyfin-media-player` (it builds ok without it). Should I report this here or make a separate issue?

How I discovered that jellyfin is to blame:
```console
nix-store --query --referrers-closure "/nix/store/7ijasfsclacmnzk2sbkxspdj6sviwcwr-qtwebengine-5.15.19-bin"

/nix/store/7ijasfsclacmnzk2sbkxspdj6sviwcwr-qtwebengine-5.15.19-bin
/nix/store/vpswg3r4k6f2s9l8krrnrppasyidq7b7-jellyfin-media-player-1.12.0
/nix/store/sljphxqsx9hc0jivfw8vvs6l0pvpamfd-system-path
/nix/store/m20p9jd6m9dfpy94c5panbp421h4wc9f-dbus-1
/nix/store/1ivkzi15dryv79db6fqf74dmsfma30ip-X-Restart-Triggers-dbus
/nix/store/2qv1q9bpg4wzy3xw5b10lhhjqgj89b83-unit-accounts-daemon.service
/nix/store/6amx7w1l3qk0rrpm2piw120a4cm93yzf-unit-dbus.service
/nix/store/8nnap2jn0xzklsk9slnf5cl5kxax91p7-X-Restart-Triggers-polkit
/nix/store/y473daskgiqw9qn703cvd0zzw6nvq551-unit-polkit.service
/nix/store/466vn766my205xk9caiximgqnnw400i2-system-units
/nix/store/5jj1b4f5z88bwcg29fk069d19mlf576y-unit-dbus.service
/nix/store/pn0f1bp6q180kslpgkf36kvx9ppv7yzl-user-units
/nix/store/qxsk72r95815pzifh8azg216fqm5jcd1-etc
/nix/store/ygk5bx41zp7hwwh92lhkhbxaf8mwgwvs-nixos-system-nixos-25.11.20250825.3b9f00d
```

Error I got while upgrading the system:
```console
• Updated input 'nixpkgs':
    'github:nixos/nixpkgs/3b9f00d7a7bf68acd4c4abb9d43695afb04e03a5?narHash=sha256-XexyKZpf46cMiO5Vbj%2BdWSAXOnr285GHsMch8FBoHbc%3D' (2025-08-25)
  → 'github:nixos/nixpkgs/8a6d5427d99ec71c64f0b93d45778c889005d9c2?narHash=sha256-cr748nSmpfvnhqSXPiCfUPxRz2FJnvf/RjJGvFfaCsM%3D' (2025-08-27)
building the system configuration...
error:
       … while calling the 'head' builtin
         at /nix/store/r6g8ksyz42q28va8qjd021fwlxs010xw-source/lib/attrsets.nix:1544:13:
         1543|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1544|             head values
             |             ^
         1545|           else

       … while evaluating the attribute 'value'
         at /nix/store/r6g8ksyz42q28va8qjd021fwlxs010xw-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/r6g8ksyz42q28va8qjd021fwlxs010xw-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating definitions from `/nix/store/r6g8ksyz42q28va8qjd021fwlxs010xw-source/nixos/modules/system/activation/activatable-system.nix':

       … while evaluating the option `system.activationScripts.etc.text':

       … while evaluating definitions from `/nix/store/r6g8ksyz42q28va8qjd021fwlxs010xw-source/nixos/modules/system/etc/etc-activation.nix':

       … while evaluating definitions from `/nix/store/r6g8ksyz42q28va8qjd021fwlxs010xw-source/nixos/modules/system/etc/etc.nix':

       … while evaluating the option `environment.etc.dbus-1.source':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘qtwebengine-5.15.19’ in /nix/store/r6g8ksyz42q28va8qjd021fwlxs010xw-source/pkgs/development/libraries/qt-5/modules/qtwebengine.nix:442 is marked as insecure, refusing to evaluate.


       Known issues:
        - qt5 qtwebengine is unmaintained upstream since april 2025.
       It is based on chromium 87.0.4280.144, and supposedly patched up to 135.0.7049.95 which is outdated.

       Security issues are frequently discovered in chromium.
       The following list of CVEs was fixed in the life cycle of chromium 138 and likely also affects qtwebengine:
       - CVE-2025-8879
       - CVE-2025-8880
       - CVE-2025-8901
       - CVE-2025-8881
       - CVE-2025-8882
       - CVE-2025-8576
       - CVE-2025-8577
       - CVE-2025-8578
       - CVE-2025-8579
       - CVE-2025-8580
       - CVE-2025-8581
       - CVE-2025-8582
       - CVE-2025-8583
       - CVE-2025-8292
       - CVE-2025-8010
       - CVE-2025-8011
       - CVE-2025-7656
       - CVE-2025-6558 (known to be exploited in the wild)
       - CVE-2025-7657
       - CVE-2025-6554
       - CVE-2025-6555
       - CVE-2025-6556
       - CVE-2025-6557

       The actual list of CVEs affecting qtwebengine is likely much longer,
       as this list is missing issues fixed in chromium 136/137 and even more
       issues are continuously discovered and lack upstream fixes in qtwebengine.


       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) for `nixos-rebuild` you can add ‘qtwebengine-5.15.19’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "qtwebengine-5.15.19"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘qtwebengine-5.15.19’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "qtwebengine-5.15.19"
              ];
            }
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/bs/.config/nixos-config#nixosConfigurations."nixos".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

My system:
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.43, NixOS, 25.11 (Xantusia), 25.11.20250825.3b9f00d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/r33xw4w5nmpmfac4g47h1lmrcl4qlz7k-source`
