From: "pinarruiz" <pinarruiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `sane-airscan`: `libsane-airscan.so.1` No such file or directory
Date: Wed, 12 Aug 2026 05:33:40 +0000
Message-ID: <551744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551744
X-GitHub-Login: pinarruiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When adding `sane-airscan` to the `hardware.sane.extraBackends` option, the library `libsane-airscan.so.1` is not found on the library directory, as it's not present

### Steps to reproduce

```nix
services.udev.packages = with pkgs; [ sane-airscan ];

hardware.sane = {
  enable = true;
  dsseries.enable = true;
  brscan4.enable = true;
  brscan5.enable = true;
  drivers.scanSnap.enable = true;
  extraBackends = with pkgs; [
    sane-airscan
    hplipWithPlugin
    epkowa
  ];
};
```

With that in your config, run: `SANE_DEBUG_DLL="128" scanimage -L`

The log output displays a lot of lines, but specific to airscan:

```console
[07:19:13.223567] [dll] sane_init/read_dlld: considering /etc/sane-config/dll.d/airscan
[07:19:13.223621] [dll] sane_init/read_config: reading dll.d/airscan
[07:19:13.223655] [dll] add_backend: adding backend `airscan'
[07:19:16.835082] [dll] load: searching backend `airscan' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:16.835089] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-airscan.so.1'
[07:19:16.835099] [dll] load: couldn't open `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-airscan.so.1' (No such file or directory)
[07:19:16.835133] [dll] load: couldn't find backend `airscan' (No such file or directory)
```

The full log is attached in the `Relevant log output` section

### Expected behaviour

The `scanimage -L` can find `libsane-airscan.so.1`.

### Screenshots

_No response_

### Relevant log output

```console
[07:19:13.223242] [sanei_debug] Setting debug level of dll to 128.
[07:19:13.223438] [dll] sane_init: SANE dll backend version 1.0.13 from sane-backends 1.4.0
[07:19:13.223482] [dll] sane_init/read_dlld: attempting to open directory `/etc/sane-config/dll.d'
[07:19:13.223527] [dll] sane_init/read_dlld: using config directory `/etc/sane-config/dll.d'
[07:19:13.223567] [dll] sane_init/read_dlld: considering /etc/sane-config/dll.d/airscan
[07:19:13.223621] [dll] sane_init/read_config: reading dll.d/airscan
[07:19:13.223655] [dll] add_backend: adding backend `airscan'
[07:19:13.223685] [dll] sane_init/read_dlld: considering /etc/sane-config/dll.d/dsseries.conf
[07:19:13.223728] [dll] sane_init/read_config: reading dll.d/dsseries.conf
[07:19:13.223752] [dll] add_backend: adding backend `dsseries'
[07:19:13.223776] [dll] sane_init/read_dlld: considering /etc/sane-config/dll.d/brother5.conf
[07:19:13.223817] [dll] sane_init/read_config: reading dll.d/brother5.conf
[07:19:13.223840] [dll] add_backend: adding backend `brother5'
[07:19:13.223869] [dll] sane_init/read_dlld: done.
[07:19:13.223898] [dll] sane_init/read_config: reading dll.conf
[07:19:13.223932] [dll] add_backend: adding backend `net'
[07:19:13.223953] [dll] add_backend: adding backend `abaton'
[07:19:13.223972] [dll] add_backend: adding backend `agfafocus'
[07:19:13.223991] [dll] add_backend: adding backend `apple'
[07:19:13.224009] [dll] add_backend: adding backend `artec'
[07:19:13.224028] [dll] add_backend: adding backend `artec_eplus48u'
[07:19:13.224047] [dll] add_backend: adding backend `as6e'
[07:19:13.224065] [dll] add_backend: adding backend `avision'
[07:19:13.224084] [dll] add_backend: adding backend `bh'
[07:19:13.224102] [dll] add_backend: adding backend `canon'
[07:19:13.224135] [dll] add_backend: adding backend `canon630u'
[07:19:13.224155] [dll] add_backend: adding backend `canon_dr'
[07:19:13.224173] [dll] add_backend: adding backend `canon_lide70'
[07:19:13.224193] [dll] add_backend: adding backend `cardscan'
[07:19:13.224212] [dll] add_backend: adding backend `coolscan'
[07:19:13.224231] [dll] add_backend: adding backend `coolscan3'
[07:19:13.224251] [dll] add_backend: adding backend `dell1600n_net'
[07:19:13.224270] [dll] add_backend: adding backend `dmc'
[07:19:13.224289] [dll] add_backend: adding backend `epjitsu'
[07:19:13.224308] [dll] add_backend: adding backend `epson2'
[07:19:13.224328] [dll] add_backend: adding backend `epsonds'
[07:19:13.224347] [dll] add_backend: adding backend `escl'
[07:19:13.224366] [dll] add_backend: adding backend `fujitsu'
[07:19:13.224385] [dll] add_backend: adding backend `genesys'
[07:19:13.224404] [dll] add_backend: adding backend `gt68xx'
[07:19:13.224423] [dll] add_backend: adding backend `hp'
[07:19:13.224449] [dll] add_backend: adding backend `hp3500'
[07:19:13.224469] [dll] add_backend: adding backend `hp3900'
[07:19:13.224488] [dll] add_backend: adding backend `hp4200'
[07:19:13.224508] [dll] add_backend: adding backend `hp5400'
[07:19:13.224527] [dll] add_backend: adding backend `hp5590'
[07:19:13.224546] [dll] add_backend: adding backend `hpljm1005'
[07:19:13.224566] [dll] add_backend: adding backend `hpsj5s'
[07:19:13.224585] [dll] add_backend: adding backend `hs2p'
[07:19:13.224604] [dll] add_backend: adding backend `ibm'
[07:19:13.224623] [dll] add_backend: adding backend `kodak'
[07:19:13.224642] [dll] add_backend: adding backend `kodakaio'
[07:19:13.224661] [dll] add_backend: adding backend `kvs1025'
[07:19:13.224680] [dll] add_backend: adding backend `kvs20xx'
[07:19:13.224700] [dll] add_backend: adding backend `kvs40xx'
[07:19:13.224719] [dll] add_backend: adding backend `leo'
[07:19:13.224738] [dll] add_backend: adding backend `lexmark'
[07:19:13.224759] [dll] add_backend: adding backend `ma1509'
[07:19:13.224781] [dll] add_backend: adding backend `magicolor'
[07:19:13.224802] [dll] add_backend: adding backend `matsushita'
[07:19:13.224823] [dll] add_backend: adding backend `microtek'
[07:19:13.224845] [dll] add_backend: adding backend `microtek2'
[07:19:13.224866] [dll] add_backend: adding backend `mustek'
[07:19:13.224903] [dll] add_backend: adding backend `mustek_usb'
[07:19:13.224935] [dll] add_backend: adding backend `mustek_usb2'
[07:19:13.224958] [dll] add_backend: adding backend `nec'
[07:19:13.224980] [dll] add_backend: adding backend `niash'
[07:19:13.225002] [dll] add_backend: adding backend `pie'
[07:19:13.225024] [dll] add_backend: adding backend `pieusb'
[07:19:13.225045] [dll] add_backend: adding backend `pint'
[07:19:13.225067] [dll] add_backend: adding backend `pixma'
[07:19:13.225089] [dll] add_backend: adding backend `plustek'
[07:19:13.225124] [dll] add_backend: adding backend `qcam'
[07:19:13.225148] [dll] add_backend: adding backend `ricoh'
[07:19:13.225171] [dll] add_backend: adding backend `ricoh2'
[07:19:13.225192] [dll] add_backend: adding backend `rts8891'
[07:19:13.225214] [dll] add_backend: adding backend `s9036'
[07:19:13.225236] [dll] add_backend: adding backend `sceptre'
[07:19:13.225257] [dll] add_backend: adding backend `sharp'
[07:19:13.225279] [dll] add_backend: adding backend `sm3600'
[07:19:13.225300] [dll] add_backend: adding backend `sm3840'
[07:19:13.225322] [dll] add_backend: adding backend `snapscan'
[07:19:13.225343] [dll] add_backend: adding backend `sp15c'
[07:19:13.225365] [dll] add_backend: adding backend `tamarack'
[07:19:13.225387] [dll] add_backend: adding backend `teco1'
[07:19:13.225408] [dll] add_backend: adding backend `teco2'
[07:19:13.225430] [dll] add_backend: adding backend `teco3'
[07:19:13.225469] [dll] add_backend: adding backend `u12'
[07:19:13.225494] [dll] add_backend: adding backend `umax'
[07:19:13.225516] [dll] add_backend: adding backend `umax1220u'
[07:19:13.225539] [dll] add_backend: adding backend `v4l'
[07:19:13.225561] [dll] add_backend: adding backend `xerox_mfp'
[07:19:13.225583] [dll] add_backend: adding backend `hpaio'
[07:19:13.225605] [dll] add_backend: adding backend `epkowa'
[07:19:13.225627] [dll] add_backend: adding backend `brother4'
[07:19:13.225675] [dll] sane_get_devices
[07:19:13.225703] [dll] load: searching backend `brother4' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.225725] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-brother4.so.1'
[07:19:13.225757] [dll] load: couldn't open `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-brother4.so.1' (No such file or directory)
[07:19:13.225782] [dll] load: couldn't find backend `brother4' (No such file or directory)
[07:19:13.225804] [dll] load: searching backend `epkowa' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.225823] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-epkowa.so.1'
[07:19:13.225846] [dll] load: couldn't open `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-epkowa.so.1' (No such file or directory)
[07:19:13.225867] [dll] load: couldn't find backend `epkowa' (No such file or directory)
[07:19:13.225886] [dll] load: searching backend `hpaio' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.225904] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-hpaio.so.1'
[07:19:13.225927] [dll] load: couldn't open `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-hpaio.so.1' (No such file or directory)
[07:19:13.225948] [dll] load: couldn't find backend `hpaio' (No such file or directory)
[07:19:13.225967] [dll] load: searching backend `xerox_mfp' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.225985] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-xerox_mfp.so.1'
[07:19:13.226015] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-xerox_mfp.so.1'
[07:19:13.226367] [dll] init: initializing backend `xerox_mfp'
[07:19:13.231083] [dll] init: backend `xerox_mfp' is version 1.0.13
[07:19:13.231170] [dll] load: searching backend `v4l' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.231177] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-v4l.so.1'
[07:19:13.231187] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-v4l.so.1'
[07:19:13.231430] [dll] init: initializing backend `v4l'
[07:19:13.461842] [dll] init: backend `v4l' is version 1.0.5
[07:19:13.461950] [dll] load: searching backend `umax1220u' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.461968] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-umax1220u.so.1'
[07:19:13.462014] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-umax1220u.so.1'
[07:19:13.462378] [dll] init: initializing backend `umax1220u'
[07:19:13.462513] [dll] init: backend `umax1220u' is version 1.0.2
[07:19:13.462528] [dll] load: searching backend `umax' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.462540] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-umax.so.1'
[07:19:13.462556] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-umax.so.1'
[07:19:13.462809] [dll] init: initializing backend `umax'
[07:19:13.463082] [dll] init: backend `umax' is version 1.0.45
[07:19:13.463097] [dll] load: searching backend `u12' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.463154] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-u12.so.1'
[07:19:13.463171] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-u12.so.1'
[07:19:13.463395] [dll] init: initializing backend `u12'
[07:19:13.463556] [dll] init: backend `u12' is version 1.0.0
[07:19:13.463570] [dll] load: searching backend `teco3' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.463580] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-teco3.so.1'
[07:19:13.463594] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-teco3.so.1'
[07:19:13.463729] [dll] init: initializing backend `teco3'
[07:19:13.463840] [dll] init: backend `teco3' is version 1.0.1
[07:19:13.463852] [dll] load: searching backend `teco2' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.463862] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-teco2.so.1'
[07:19:13.463877] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-teco2.so.1'
[07:19:13.464015] [dll] init: initializing backend `teco2'
[07:19:13.464143] [dll] init: backend `teco2' is version 1.0.10
[07:19:13.464156] [dll] load: searching backend `teco1' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.464165] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-teco1.so.1'
[07:19:13.464179] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-teco1.so.1'
[07:19:13.464301] [dll] init: initializing backend `teco1'
[07:19:13.464418] [dll] init: backend `teco1' is version 1.0.10
[07:19:13.464430] [dll] load: searching backend `tamarack' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.464441] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-tamarack.so.1'
[07:19:13.464454] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-tamarack.so.1'
[07:19:13.464601] [dll] init: initializing backend `tamarack'
[07:19:13.464654] [dll] init: backend `tamarack' is version 1.0.0
[07:19:13.464664] [dll] load: searching backend `sp15c' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.464673] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-sp15c.so.1'
[07:19:13.464686] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-sp15c.so.1'
[07:19:13.464814] [dll] init: initializing backend `sp15c'
[07:19:13.464846] [dll] init: backend `sp15c' is version 1.0.0
[07:19:13.464857] [dll] load: searching backend `snapscan' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.464866] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-snapscan.so.1'
[07:19:13.464879] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-snapscan.so.1'
[07:19:13.465050] [dll] init: initializing backend `snapscan'
[07:19:13.465174] [dll] init: backend `snapscan' is version 1.4.53
[07:19:13.465185] [dll] load: searching backend `sm3840' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.465194] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-sm3840.so.1'
[07:19:13.465207] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-sm3840.so.1'
[07:19:13.465362] [dll] init: initializing backend `sm3840'
[07:19:13.465403] [dll] init: backend `sm3840' is version 1.0.0
[07:19:13.465414] [dll] load: searching backend `sm3600' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.465424] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-sm3600.so.1'
[07:19:13.465437] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-sm3600.so.1'
[07:19:13.465562] [dll] init: initializing backend `sm3600'
[07:19:13.465595] [dll] init: backend `sm3600' is version 1.0.6
[07:19:13.465605] [dll] load: searching backend `sharp' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.465613] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-sharp.so.1'
[07:19:13.465625] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-sharp.so.1'
[07:19:13.465753] [dll] init: initializing backend `sharp'
[07:19:13.465818] [dll] init: backend `sharp' is version 1.0.0
[07:19:13.465829] [dll] load: searching backend `sceptre' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.465837] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-sceptre.so.1'
[07:19:13.465849] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-sceptre.so.1'
[07:19:13.465966] [dll] init: initializing backend `sceptre'
[07:19:13.466020] [dll] init: backend `sceptre' is version 1.0.10
[07:19:13.466030] [dll] load: searching backend `s9036' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.466038] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-s9036.so.1'
[07:19:13.466050] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-s9036.so.1'
[07:19:13.466169] [dll] init: initializing backend `s9036'
[07:19:13.466211] [dll] init: backend `s9036' is version 1.0.0
[07:19:13.466226] [dll] load: searching backend `rts8891' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.466240] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-rts8891.so.1'
[07:19:13.466253] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-rts8891.so.1'
[07:19:13.466406] [dll] init: initializing backend `rts8891'
[07:19:13.466461] [dll] init: backend `rts8891' is version 1.0.2401
[07:19:13.466496] [dll] load: searching backend `ricoh2' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.466504] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-ricoh2.so.1'
[07:19:13.466515] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-ricoh2.so.1'
[07:19:13.466637] [dll] init: initializing backend `ricoh2'
[07:19:13.466666] [dll] init: backend `ricoh2' is version 1.0.0
[07:19:13.466676] [dll] load: searching backend `ricoh' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.466683] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-ricoh.so.1'
[07:19:13.466694] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-ricoh.so.1'
[07:19:13.466794] [dll] init: initializing backend `ricoh'
[07:19:13.466832] [dll] init: backend `ricoh' is version 1.0.0
[07:19:13.466842] [dll] load: searching backend `qcam' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.466849] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-qcam.so.1'
[07:19:13.466860] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-qcam.so.1'
[07:19:13.466957] [dll] init: initializing backend `qcam'
[07:19:13.466979] [dll] init: backend `qcam' is version 1.0.0
[07:19:13.466988] [dll] load: searching backend `plustek' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.466996] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-plustek.so.1'
[07:19:13.467007] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-plustek.so.1'
[07:19:13.467160] [dll] init: initializing backend `plustek'
[07:19:13.467362] [dll] init: backend `plustek' is version 1.0.0
[07:19:13.467372] [dll] load: searching backend `pixma' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.467379] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-pixma.so.1'
[07:19:13.467390] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-pixma.so.1'
[07:19:13.467599] [dll] init: initializing backend `pixma'
[07:19:13.467654] [dll] init: backend `pixma' is version 1.0.28
[07:19:13.988506] [dll] load: searching backend `pint' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.988589] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-pint.so.1'
[07:19:13.988629] [dll] load: couldn't open `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-pint.so.1' (No such file or directory)
[07:19:13.988648] [dll] load: couldn't find backend `pint' (No such file or directory)
[07:19:13.988663] [dll] load: searching backend `pieusb' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.988676] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-pieusb.so.1'
[07:19:13.988708] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-pieusb.so.1'
[07:19:13.989233] [dll] init: initializing backend `pieusb'
[07:19:13.989394] [dll] init: backend `pieusb' is version 1.0.1
[07:19:13.989432] [dll] load: searching backend `pie' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.989447] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-pie.so.1'
[07:19:13.989467] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-pie.so.1'
[07:19:13.989707] [dll] init: initializing backend `pie'
[07:19:13.989837] [dll] init: backend `pie' is version 1.0.9
[07:19:13.989855] [dll] load: searching backend `niash' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.989869] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-niash.so.1'
[07:19:13.989889] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-niash.so.1'
[07:19:13.990135] [dll] init: initializing backend `niash'
[07:19:13.990195] [dll] init: backend `niash' is version 1.0.1
[07:19:13.990212] [dll] load: searching backend `nec' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.990225] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-nec.so.1'
[07:19:13.990246] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-nec.so.1'
[07:19:13.990452] [dll] init: initializing backend `nec'
[07:19:13.990529] [dll] init: backend `nec' is version 1.0.0
[07:19:13.990547] [dll] load: searching backend `mustek_usb2' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.990561] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-mustek_usb2.so.1'
[07:19:13.990581] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-mustek_usb2.so.1'
[07:19:13.990804] [dll] init: initializing backend `mustek_usb2'
[07:19:13.990835] [dll] init: backend `mustek_usb2' is version 1.0.10
[07:19:13.990888] [dll] load: searching backend `mustek_usb' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.990902] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-mustek_usb.so.1'
[07:19:13.990923] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-mustek_usb.so.1'
[07:19:13.991164] [dll] init: initializing backend `mustek_usb'
[07:19:13.991264] [dll] init: backend `mustek_usb' is version 1.0.18
[07:19:13.991281] [dll] load: searching backend `mustek' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.991295] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-mustek.so.1'
[07:19:13.991315] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-mustek.so.1'
[07:19:13.991703] [dll] init: initializing backend `mustek'
[07:19:13.991960] [dll] init: backend `mustek' is version 1.0.138
[07:19:13.991977] [dll] load: searching backend `microtek2' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.991988] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-microtek2.so.1'
[07:19:13.992006] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-microtek2.so.1'
[07:19:13.992212] [dll] init: initializing backend `microtek2'
[07:19:13.992307] [dll] init: backend `microtek2' is version 1.0.0
[07:19:13.992328] [dll] load: searching backend `microtek' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.992340] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-microtek.so.1'
[07:19:13.992372] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-microtek.so.1'
[07:19:13.992550] [dll] init: initializing backend `microtek'
[07:19:13.992620] [dll] init: backend `microtek' is version 1.0.0
[07:19:13.992635] [dll] load: searching backend `matsushita' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.992646] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-matsushita.so.1'
[07:19:13.992664] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-matsushita.so.1'
[07:19:13.992821] [dll] init: initializing backend `matsushita'
[07:19:13.992924] [dll] init: backend `matsushita' is version 1.0.7
[07:19:13.992937] [dll] load: searching backend `magicolor' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:13.992948] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-magicolor.so.1'
[07:19:13.992963] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-magicolor.so.1'
[07:19:13.994872] [dll] init: initializing backend `magicolor'
[07:19:13.994953] [dll] init: backend `magicolor' is version 1.0.1
[07:19:15.508876] [dll] load: searching backend `ma1509' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:15.508997] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-ma1509.so.1'
[07:19:15.509040] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-ma1509.so.1'
[07:19:15.509569] [dll] init: initializing backend `ma1509'
[07:19:15.509689] [dll] init: backend `ma1509' is version 1.0.3
[07:19:15.509705] [dll] load: searching backend `lexmark' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:15.509716] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-lexmark.so.1'
[07:19:15.509733] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-lexmark.so.1'
[07:19:15.509981] [dll] init: initializing backend `lexmark'
[07:19:15.510059] [dll] init: backend `lexmark' is version 1.0.32
[07:19:15.510128] [dll] load: searching backend `leo' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:15.510139] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-leo.so.1'
[07:19:15.510156] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-leo.so.1'
[07:19:15.510322] [dll] init: initializing backend `leo'
[07:19:15.510479] [dll] init: backend `leo' is version 1.0.11
[07:19:15.510495] [dll] load: searching backend `kvs40xx' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:15.510505] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-kvs40xx.so.1'
[07:19:15.510522] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-kvs40xx.so.1'
[07:19:15.510736] [dll] init: initializing backend `kvs40xx'
[07:19:15.510779] [dll] init: backend `kvs40xx' is version 1.0.1
[07:19:15.510820] [dll] load: searching backend `kvs20xx' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:15.510830] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-kvs20xx.so.1'
[07:19:15.510845] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-kvs20xx.so.1'
[07:19:15.511025] [dll] init: initializing backend `kvs20xx'
[07:19:15.511062] [dll] init: backend `kvs20xx' is version 1.0.2
[07:19:15.511132] [dll] load: searching backend `kvs1025' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:15.511158] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-kvs1025.so.1'
[07:19:15.511173] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-kvs1025.so.1'
[07:19:15.511385] [dll] init: initializing backend `kvs1025'
[07:19:15.511456] [dll] init: backend `kvs1025' is version 1.0.5
[07:19:15.511468] [dll] load: searching backend `kodakaio' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:15.511478] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-kodakaio.so.1'
[07:19:15.511493] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-kodakaio.so.1'
[07:19:15.513092] [dll] init: initializing backend `kodakaio'
[07:19:15.513176] [dll] init: backend `kodakaio' is version 1.0.3
[07:19:15.514161] [dll] load: searching backend `kodak' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:15.514205] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-kodak.so.1'
[07:19:15.514228] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-kodak.so.1'
[07:19:15.514465] [dll] init: initializing backend `kodak'
[07:19:15.514477] [dll] init: backend `kodak' is version 1.0.7
[07:19:15.514526] [dll] load: searching backend `ibm' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:15.514535] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-ibm.so.1'
[07:19:15.514547] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-ibm.so.1'
[07:19:15.514672] [dll] init: initializing backend `ibm'
[07:19:15.514717] [dll] init: backend `ibm' is version 1.0.0
[07:19:15.514727] [dll] load: searching backend `hs2p' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:15.514734] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-hs2p.so.1'
[07:19:15.514746] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-hs2p.so.1'
[07:19:15.514865] [dll] init: initializing backend `hs2p'
[07:19:15.514918] [dll] init: backend `hs2p' is version 1.0.0
[07:19:15.514928] [dll] load: searching backend `hpsj5s' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:15.514935] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-hpsj5s.so.1'
[07:19:15.514947] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-hpsj5s.so.1'
[07:19:15.515073] [dll] init: initializing backend `hpsj5s'
[07:19:15.515097] [dll] init: backend `hpsj5s' is version 1.0.3
[07:19:15.515123] [dll] load: searching backend `hpljm1005' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:15.515134] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-hpljm1005.so.1'
[07:19:15.515145] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-hpljm1005.so.1'
[07:19:15.515267] [dll] init: initializing backend `hpljm1005'
[07:19:15.515309] [dll] init: backend `hpljm1005' is version 1.0.1
[07:19:15.515318] [dll] load: searching backend `hp5590' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:15.515326] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-hp5590.so.1'
[07:19:15.515336] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-hp5590.so.1'
[07:19:15.515461] [dll] init: initializing backend `hp5590'
[07:19:15.515488] [dll] init: backend `hp5590' is version 1.0.8
[07:19:15.515497] [dll] load: searching backend `hp5400' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:15.515504] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-hp5400.so.1'
[07:19:15.515515] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-hp5400.so.1'
[07:19:15.515631] [dll] init: initializing backend `hp5400'
[07:19:15.515675] [dll] init: backend `hp5400' is version 1.0.3
[07:19:15.515683] [dll] load: searching backend `hp4200' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:15.515690] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-hp4200.so.1'
[07:19:15.515701] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-hp4200.so.1'
[07:19:15.515744] [dll] init: initializing backend `hp4200'
[07:19:15.515756] [dll] init: backend `hp4200' is version 1.0.0
[07:19:15.515759] [dll] load: searching backend `hp3900' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:15.515761] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-hp3900.so.1'
[07:19:15.515764] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-hp3900.so.1'
[07:19:15.516794] [dll] init: initializing backend `hp3900'
[07:19:15.516818] [dll] init: backend `hp3900' is version 1.0.0
[07:19:15.516822] [dll] load: searching backend `hp3500' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:15.516824] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-hp3500.so.1'
[07:19:15.516828] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-hp3500.so.1'
[07:19:15.516875] [dll] init: initializing backend `hp3500'
[07:19:15.516885] [dll] init: backend `hp3500' is version 1.0.0
[07:19:15.516890] [dll] load: searching backend `hp' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:15.516892] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-hp.so.1'
[07:19:15.516896] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-hp.so.1'
[07:19:15.516953] [dll] init: initializing backend `hp'
[07:19:15.516961] [dll] init: backend `hp' is version 1.0.8
[07:19:15.516995] [dll] load: searching backend `gt68xx' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:15.516997] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-gt68xx.so.1'
[07:19:15.517001] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-gt68xx.so.1'
[07:19:15.517051] [dll] init: initializing backend `gt68xx'
[07:19:15.517082] [dll] init: backend `gt68xx' is version 1.0.84
[07:19:15.517105] [dll] load: searching backend `genesys' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:15.517110] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-genesys.so.1'
[07:19:15.517114] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-genesys.so.1'
[07:19:15.517321] [dll] init: initializing backend `genesys'
[07:19:15.517548] [dll] init: backend `genesys' is version 1.0.0
[07:19:15.517567] [dll] load: searching backend `fujitsu' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:15.517570] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-fujitsu.so.1'
[07:19:15.517575] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-fujitsu.so.1'
[07:19:15.517626] [dll] init: initializing backend `fujitsu'
[07:19:15.517631] [dll] init: backend `fujitsu' is version 1.0.140
[07:19:15.517659] [dll] load: searching backend `escl' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:15.517661] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-escl.so.1'
[07:19:15.517664] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-escl.so.1'
[07:19:15.523242] [dll] init: initializing backend `escl'
[07:19:15.523309] [dll] init: backend `escl' is version 1.0.0
[07:19:15.523455] [dll] load: searching backend `epsonds' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:15.523459] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-epsonds.so.1'
[07:19:15.523463] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-epsonds.so.1'
[07:19:15.523550] [dll] init: initializing backend `epsonds'
[07:19:15.523568] [dll] init: backend `epsonds' is version 1.0.0
[07:19:15.523701] [dll] load: searching backend `epson2' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:15.523704] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-epson2.so.1'
[07:19:15.523708] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-epson2.so.1'
[07:19:15.523778] [dll] init: initializing backend `epson2'
[07:19:15.523792] [dll] init: backend `epson2' is version 1.0.124
[07:19:16.524165] [dll] load: searching backend `epjitsu' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:16.524309] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-epjitsu.so.1'
[07:19:16.524369] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-epjitsu.so.1'
[07:19:16.525038] [dll] init: initializing backend `epjitsu'
[07:19:16.525084] [dll] init: backend `epjitsu' is version 1.0.33
[07:19:16.525293] [dll] load: searching backend `dmc' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:16.525315] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-dmc.so.1'
[07:19:16.525343] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-dmc.so.1'
[07:19:16.525703] [dll] init: initializing backend `dmc'
[07:19:16.525842] [dll] init: backend `dmc' is version 1.0.0
[07:19:16.525867] [dll] load: searching backend `dell1600n_net' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:16.525885] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-dell1600n_net.so.1'
[07:19:16.525913] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-dell1600n_net.so.1'
[07:19:16.526378] [dll] init: initializing backend `dell1600n_net'
[07:19:16.526399] [dll] init: backend `dell1600n_net' is version 1.0.0
[07:19:16.826742] [dll] load: searching backend `coolscan3' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:16.826843] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-coolscan3.so.1'
[07:19:16.826894] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-coolscan3.so.1'
[07:19:16.827461] [dll] init: initializing backend `coolscan3'
[07:19:16.827566] [dll] init: backend `coolscan3' is version 1.0.0
[07:19:16.827698] [dll] load: searching backend `coolscan' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:16.827715] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-coolscan.so.1'
[07:19:16.827739] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-coolscan.so.1'
[07:19:16.828089] [dll] init: initializing backend `coolscan'
[07:19:16.828295] [dll] init: backend `coolscan' is version 1.0.0
[07:19:16.828317] [dll] load: searching backend `cardscan' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:16.828331] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-cardscan.so.1'
[07:19:16.828351] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-cardscan.so.1'
[07:19:16.828648] [dll] init: initializing backend `cardscan'
[07:19:16.828720] [dll] init: backend `cardscan' is version 1.0.3
[07:19:16.828771] [dll] load: searching backend `canon_lide70' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:16.828785] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-canon_lide70.so.1'
[07:19:16.828805] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-canon_lide70.so.1'
[07:19:16.829095] [dll] init: initializing backend `canon_lide70'
[07:19:16.829186] [dll] init: backend `canon_lide70' is version 1.0.0
[07:19:16.829210] [dll] load: searching backend `canon_dr' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:16.829223] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-canon_dr.so.1'
[07:19:16.829240] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-canon_dr.so.1'
[07:19:16.829512] [dll] init: initializing backend `canon_dr'
[07:19:16.829544] [dll] init: backend `canon_dr' is version 1.0.65
[07:19:16.829697] [dll] load: searching backend `canon630u' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:16.829710] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-canon630u.so.1'
[07:19:16.829728] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-canon630u.so.1'
[07:19:16.829945] [dll] init: initializing backend `canon630u'
[07:19:16.830012] [dll] init: backend `canon630u' is version 1.0.1
[07:19:16.830026] [dll] load: searching backend `canon' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:16.830037] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-canon.so.1'
[07:19:16.830053] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-canon.so.1'
[07:19:16.830240] [dll] init: initializing backend `canon'
[07:19:16.830300] [dll] init: backend `canon' is version 1.0.0
[07:19:16.830313] [dll] load: searching backend `bh' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:16.830324] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-bh.so.1'
[07:19:16.830341] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-bh.so.1'
[07:19:16.830517] [dll] init: initializing backend `bh'
[07:19:16.830593] [dll] init: backend `bh' is version 1.0.4
[07:19:16.830607] [dll] load: searching backend `avision' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:16.830617] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-avision.so.1'
[07:19:16.830649] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-avision.so.1'
[07:19:16.830918] [dll] init: initializing backend `avision'
[07:19:16.831487] [dll] init: backend `avision' is version 1.0.297
[07:19:16.831980] [dll] load: searching backend `as6e' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:16.831990] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-as6e.so.1'
[07:19:16.832005] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-as6e.so.1'
[07:19:16.832183] [dll] init: initializing backend `as6e'
[07:19:16.832277] [dll] load: searching backend `artec_eplus48u' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:16.832288] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-artec_eplus48u.so.1'
[07:19:16.832304] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-artec_eplus48u.so.1'
[07:19:16.832487] [dll] init: initializing backend `artec_eplus48u'
[07:19:16.832642] [dll] init: backend `artec_eplus48u' is version 1.0.0
[07:19:16.832659] [dll] load: searching backend `artec' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:16.832668] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-artec.so.1'
[07:19:16.832681] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-artec.so.1'
[07:19:16.832826] [dll] init: initializing backend `artec'
[07:19:16.832898] [dll] init: backend `artec' is version 1.0.0
[07:19:16.832911] [dll] load: searching backend `apple' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:16.832920] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-apple.so.1'
[07:19:16.832933] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-apple.so.1'
[07:19:16.833060] [dll] init: initializing backend `apple'
[07:19:16.833122] [dll] init: backend `apple' is version 1.0.0
[07:19:16.833133] [dll] load: searching backend `agfafocus' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:16.833145] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-agfafocus.so.1'
[07:19:16.833157] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-agfafocus.so.1'
[07:19:16.833291] [dll] init: initializing backend `agfafocus'
[07:19:16.833337] [dll] init: backend `agfafocus' is version 1.0.0
[07:19:16.833347] [dll] load: searching backend `abaton' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:16.833355] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-abaton.so.1'
[07:19:16.833367] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-abaton.so.1'
[07:19:16.833493] [dll] init: initializing backend `abaton'
[07:19:16.833542] [dll] init: backend `abaton' is version 1.0.0
[07:19:16.833552] [dll] load: searching backend `net' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:16.833560] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-net.so.1'
[07:19:16.833572] [dll] load: dlopen()ing `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-net.so.1'
[07:19:16.833762] [dll] init: initializing backend `net'
[07:19:16.834968] [dll] init: backend `net' is version 1.4.0
[07:19:16.834999] [dll] load: searching backend `brother5' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:16.835017] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-brother5.so.1'
[07:19:16.835031] [dll] load: couldn't open `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-brother5.so.1' (No such file or directory)
[07:19:16.835040] [dll] load: couldn't find backend `brother5' (No such file or directory)
[07:19:16.835049] [dll] load: searching backend `dsseries' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:16.835056] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-dsseries.so.1'
[07:19:16.835065] [dll] load: couldn't open `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-dsseries.so.1' (No such file or directory)
[07:19:16.835074] [dll] load: couldn't find backend `dsseries' (No such file or directory)
[07:19:16.835082] [dll] load: searching backend `airscan' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:16.835089] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-airscan.so.1'
[07:19:16.835099] [dll] load: couldn't open `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-airscan.so.1' (No such file or directory)
[07:19:16.835133] [dll] load: couldn't find backend `airscan' (No such file or directory)
[07:19:16.835141] [dll] sane_get_devices: found 2 devices
[07:19:16.835166] [dll] sane_exit: exiting
[07:19:16.835174] [dll] sane_exit: calling backend `xerox_mfp's exit function
[07:19:16.835300] [dll] sane_exit: calling backend `v4l's exit function
[07:19:16.835427] [dll] sane_exit: calling backend `umax1220u's exit function
[07:19:16.835482] [dll] sane_exit: calling backend `umax's exit function
[07:19:16.835532] [dll] sane_exit: calling backend `u12's exit function
[07:19:16.835579] [dll] sane_exit: calling backend `teco3's exit function
[07:19:16.835623] [dll] sane_exit: calling backend `teco2's exit function
[07:19:16.835661] [dll] sane_exit: calling backend `teco1's exit function
[07:19:16.835703] [dll] sane_exit: calling backend `tamarack's exit function
[07:19:16.835741] [dll] sane_exit: calling backend `sp15c's exit function
[07:19:16.835777] [dll] sane_exit: calling backend `snapscan's exit function
[07:19:16.835820] [dll] sane_exit: calling backend `sm3840's exit function
[07:19:16.835862] [dll] sane_exit: calling backend `sm3600's exit function
[07:19:16.835902] [dll] sane_exit: calling backend `sharp's exit function
[07:19:16.835940] [dll] sane_exit: calling backend `sceptre's exit function
[07:19:16.835977] [dll] sane_exit: calling backend `s9036's exit function
[07:19:16.836013] [dll] sane_exit: calling backend `rts8891's exit function
[07:19:16.836053] [dll] sane_exit: calling backend `ricoh2's exit function
[07:19:16.836096] [dll] sane_exit: calling backend `ricoh's exit function
[07:19:16.836146] [dll] sane_exit: calling backend `qcam's exit function
[07:19:16.836185] [dll] sane_exit: calling backend `plustek's exit function
[07:19:16.836225] [dll] sane_exit: calling backend `pixma's exit function
[07:19:16.836273] [dll] sane_exit: calling backend `pieusb's exit function
[07:19:16.836354] [dll] sane_exit: calling backend `pie's exit function
[07:19:16.836389] [dll] sane_exit: calling backend `niash's exit function
[07:19:16.836424] [dll] sane_exit: calling backend `nec's exit function
[07:19:16.836458] [dll] sane_exit: calling backend `mustek_usb2's exit function
[07:19:16.836497] [dll] sane_exit: calling backend `mustek_usb's exit function
[07:19:16.836532] [dll] sane_exit: calling backend `mustek's exit function
[07:19:16.836606] [dll] sane_exit: calling backend `microtek2's exit function
[07:19:16.836644] [dll] sane_exit: calling backend `microtek's exit function
[07:19:16.836681] [dll] sane_exit: calling backend `matsushita's exit function
[07:19:16.836715] [dll] sane_exit: calling backend `magicolor's exit function
[07:19:16.836794] [dll] sane_exit: calling backend `ma1509's exit function
[07:19:16.836834] [dll] sane_exit: calling backend `lexmark's exit function
[07:19:16.836882] [dll] sane_exit: calling backend `leo's exit function
[07:19:16.836932] [dll] sane_exit: calling backend `kvs40xx's exit function
[07:19:16.836969] [dll] sane_exit: calling backend `kvs20xx's exit function
[07:19:16.837006] [dll] sane_exit: calling backend `kvs1025's exit function
[07:19:16.837043] [dll] sane_exit: calling backend `kodakaio's exit function
[07:19:16.837081] [dll] sane_exit: calling backend `kodak's exit function
[07:19:16.837127] [dll] sane_exit: calling backend `ibm's exit function
[07:19:16.837162] [dll] sane_exit: calling backend `hs2p's exit function
[07:19:16.837199] [dll] sane_exit: calling backend `hpsj5s's exit function
[07:19:16.837245] [dll] sane_exit: calling backend `hpljm1005's exit function
[07:19:16.837277] [dll] sane_exit: calling backend `hp5590's exit function
[07:19:16.837311] [dll] sane_exit: calling backend `hp5400's exit function
[07:19:16.837348] [dll] sane_exit: calling backend `hp4200's exit function
[07:19:16.837384] [dll] sane_exit: calling backend `hp3900's exit function
[07:19:16.837422] [dll] sane_exit: calling backend `hp3500's exit function
[07:19:16.837459] [dll] sane_exit: calling backend `hp's exit function
[07:19:16.837495] [dll] sane_exit: calling backend `gt68xx's exit function
[07:19:16.837533] [dll] sane_exit: calling backend `genesys's exit function
[07:19:16.837666] [dll] sane_exit: calling backend `fujitsu's exit function
[07:19:16.837700] [dll] sane_exit: calling backend `escl's exit function
[07:19:16.837745] [dll] sane_exit: calling backend `epsonds's exit function
[07:19:16.837782] [dll] sane_exit: calling backend `epson2's exit function
[07:19:16.837819] [dll] sane_exit: calling backend `epjitsu's exit function
[07:19:16.837852] [dll] sane_exit: calling backend `dmc's exit function
[07:19:16.837881] [dll] sane_exit: calling backend `dell1600n_net's exit function
[07:19:16.837912] [dll] sane_exit: calling backend `coolscan3's exit function
[07:19:16.837945] [dll] sane_exit: calling backend `coolscan's exit function
[07:19:16.837973] [dll] sane_exit: calling backend `cardscan's exit function
[07:19:16.838004] [dll] sane_exit: calling backend `canon_lide70's exit function
[07:19:16.838043] [dll] sane_exit: calling backend `canon_dr's exit function
[07:19:16.838072] [dll] sane_exit: calling backend `canon630u's exit function
[07:19:16.838102] [dll] sane_exit: calling backend `canon's exit function
[07:19:16.838138] [dll] sane_exit: calling backend `bh's exit function
[07:19:16.838165] [dll] sane_exit: calling backend `avision's exit function
[07:19:16.838215] [dll] sane_exit: calling backend `artec_eplus48u's exit function
[07:19:16.838244] [dll] sane_exit: calling backend `artec's exit function
[07:19:16.838273] [dll] sane_exit: calling backend `apple's exit function
[07:19:16.838299] [dll] sane_exit: calling backend `agfafocus's exit function
[07:19:16.838324] [dll] sane_exit: calling backend `abaton's exit function
[07:19:16.838349] [dll] sane_exit: calling backend `net's exit function
[07:19:16.838555] [dll] sane_exit: finished
```

### Additional context

Running the command with something like:

`LD_LIBRARY_PATH=/nix/store/zbsc9pr7afg1jylz82a7lp2bvgzdz45q-sane-airscan-0.99.37/lib/sane scanimage -L` 

makes airscan work, this is an example, and not stable between builds, as the store path will change


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.44, NixOS, 26.05 (Yarara), 26.05.20260811.70cc455`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/b0l3b80vwcll1iscnx7f1grribwd1519-source`

### Notify maintainers

Im adding both `sane` and `sane-airscan` mantainers, as I don't know where the issue lies.

@zaninime 
@symphorien 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/551744
