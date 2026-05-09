From: "nikamarisa" <nikamarisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm should use systemd-userdbd
Date: Sat, 09 May 2026 11:14:09 +0000
Message-ID: <458058.c4412387075@nixpkgs.nixlore.dev>
In-Reply-To: <458058@nixpkgs.nixlore.dev>
References: <458058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458058#issuecomment-4412387075
X-GitHub-Login: nikamarisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The root cause is that queries of the shadow database bypass nsncd/nscd. On NixOS this means such queries are not aware of the NSS modules defined in `config.system.nssModules.path`, which includes nss_systemd.

This means pam_unix's helper binary unix_chkpwd can't find the dynamic greeter users.

To solve this, one can
- point `/run/wrappers/bin/unix_chkpwd` to a wrapped version which adds  `config.system.nssModules.path` to `LD_LIBRARY_PATH`
- or add a PAM module which talks directly to systemd-userdbd, such as  [pam_sduserdb](https://github.com/erincandescent/pam_sduserdb/).

I have been using the both approaches on 25.11, the first from early December until mid February, and the second one since then.

There might be minor parts missing in these examples, since i've extracted them from my configuration but they should work as is.

### with wrapped `unix_chkpwd`
```nix
{
  config,
  pkgs,
  lib,
  ...
}:
{
  nixpkgs.overlays = [
    (final: prev: {
      # build gdm with userdb-support
      gdm = prev.gdm.overrideAttrs (
        finalAttrs: prevAttrs: {
          postPatch = final.lib.strings.concatLines (
            final.lib.lists.dropEnd 5 (final.lib.strings.splitString "\n" prevAttrs.postPatch)
          );
        }
      );
    })
  ];

  # enable GDM / Gnome
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  # disable the hardcoded greeter users
  users.users.gdm-greeter.enable = false;
  users.users.gdm-greeter-1.enable = false;
  users.users.gdm-greeter-2.enable = false;
  users.users.gdm-greeter-3.enable = false;
  users.users.gdm-greeter-4.enable = false;

  services.userdbd.enable = true;

  # this is where the magic happens: pam_unix needs its helper binary unix_chkpwd to be aware of nss_systemd
  security.wrappers.unix_chkpwd.source =
    let
      unix_chkpwd = pkgs.stdenvNoCC.mkDerivation {
        name = "${config.security.pam.package.name}-unix_chkpwd-with-nssModules";
        dontUnpack = true;
        buildInputs = [
          pkgs.makeBinaryWrapper
          config.security.pam.package
        ];
        buildPhase = ''
          mkdir -p $out/bin
          makeWrapper ${config.security.pam.package}/bin/unix_chkpwd $out/bin/unix_chkpwd \
            --prefix LD_LIBRARY_PATH : ${config.system.nssModules.path}
        '';
      };
    in
    lib.mkForce "${unix_chkpwd}/bin/unix_chkpwd";
}
```

### with a PAM module
(Using this patch [pam_sduserdb-no-passwd-log.patch](https://github.com/user-attachments/files/27550539/pam_sduserdb-no-passwd-log.patch))
```nix
{
  config,
  pkgs,
  lib,
  ...
}:
let
  pam-sduserdb = pkgs.callPackage (
    {
      lib,
      stdenv,
      fetchFromGitHub,
      meson,
      ninja,
      pkg-config,
      pam,
      libvarlink,
      libxcrypt,
    }:
    stdenv.mkDerivation (finalAttrs: {
      pname = "pam_sduserdb";
      version = "0-unstable-2024-03-24";

      src = fetchFromGitHub {
        owner = "erincandescent";
        repo = "pam_sduserdb";
        rev = "babf7a88caac817ffbef7f7da3893fc96ea03a38";
        hash = "sha256-PU8VsYri6DiIniWaVCQj8ACBYHLnA10NeRN0N2SMCHc=";
      };

      __structuredAttrs = true;

      # not required for it to work, but if it's used without this in a pam auth context,
      # it will write the entered password to the system journal, which is a bit undesirable
      patches = [ ./pam_sduserdb-no-passwd-log.patch ];

      nativeBuildInputs = [
        meson
        ninja
        pkg-config
      ];

      buildInputs = [
        pam
        libvarlink
        libxcrypt
      ];

      postInstall = "install -D -m 444 -t $out/share/licenses/${finalAttrs.pname} $src/COPYING";

      meta = {
        license = lib.licenses.isc;
        homepage = "https://github.com/erincandescent/pam_sduserdb/";
        description = "PAM module backed by systemd's JSON user lookup API";
        platforms = lib.platforms.linux;
      };
    })
  ) { };
in
{
  nixpkgs.overlays = [
    (final: prev: {
      # build gdm with userdb-support
      gdm = prev.gdm.overrideAttrs (
        finalAttrs: prevAttrs: {
          postPatch = final.lib.strings.concatLines (
            final.lib.lists.dropEnd 5 (final.lib.strings.splitString "\n" prevAttrs.postPatch)
          );
        }
      );
    })
  ];
  
  # enable GDM / Gnome
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;


  # disable hardcoded greeter users
  users.users.gdm-greeter.enable = false;
  users.users.gdm-greeter-1.enable = false;
  users.users.gdm-greeter-2.enable = false;
  users.users.gdm-greeter-3.enable = false;
  users.users.gdm-greeter-4.enable = false;

  services.userdbd.enable = true;

  # minimal pam rules to make gdm work
  security.pam.services.gdm-launch-environment.rules.account.sduserdb = {
    control = "sufficient";
    enable = true;
    modulePath = "${pam-sduserdb}/lib/security/pam_sduserdb.so";
    order = config.security.pam.services.gdm-launch-environment.rules.account.unix.order - 1;
  };
  security.pam.services.systemd-user.rules.account.sduserdb = {
    control = "sufficient";
    enable = true;
    modulePath = "${pam-sduserdb}/lib/security/pam_sduserdb.so";
    order = config.security.pam.services.systemd-user.rules.account.unix.order - 1;
  };
}
```

#### on 25.11
In case of NixOS 25.11, where https://github.com/NixOS/nixpkgs/pull/420889 isn't available, it's necessary override `security.pam.services.gdm-launch-environment.text` directly with 
```
auth     required       pam_succeed_if.so audit quiet_success user ingroup gdm
auth     optional       pam_permit.so

account  required       pam_succeed_if.so audit quiet_success user ingroup gdm
account  sufficient     ${pam-sduserdb}/lib/security/pam_sduserdb.so
account  sufficient     pam_unix.so

password required       pam_deny.so

session  required       pam_succeed_if.so audit quiet_success user ingroup gdm
session  required       pam_env.so conffile=/etc/pam/environment readenv=0
session  optional       ${config.systemd.package}/lib/security/pam_systemd.so
session  optional       pam_keyinit.so force revoke
session  optional       pam_permit.so
```

#### Regarding the patch
Strictly speaking [pam_sduserdb-no-passwd-log.patch](https://github.com/user-attachments/files/27550539/pam_sduserdb-no-passwd-log.patch) isn't required for GDM, but if someone was to use the unpatched PAM module in an `auth` rule instead of an `account` rule, it would log the entered password into the system journal.
