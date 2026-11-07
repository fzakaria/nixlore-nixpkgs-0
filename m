From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-ocl: fails to build due to src download being unavailable
Date: Sat, 07 Nov 2026 14:49:31 +0000
Message-ID: <473244.c6708445213@nixpkgs.nixlore.dev>
In-Reply-To: <473244@nixpkgs.nixlore.dev>
References: <473244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473244#issuecomment-6708445213
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is again (or still) an issue. My system rebuild waited 17:13 minutes for archive.org, because the Intel URL was 403.

This was not an issue at 2026-10-17 15:11:54.
```
davidak     4744  2.0  0.3 1477588 202240 ?      Ssl  14:33   1:14  |   \_ /nix/store/cvkcmlwfqqvk7vwd684dhfs45g1yghma-gnome-console-50.0/bin/kgx --gapplication-service
davidak     4751  0.0  0.0   9388  6020 pts/0    Ss   14:33   0:00  |   |   \_ /run/current-system/sw/bin/bash
root        4769  0.0  0.0  10264  4508 pts/0    S    14:33   0:00  |   |   |   \_ /nix/store/k5cri6ljmwfii20kilzkp9xarh3qbm2z-shadow-4.19.4-su/bin/su -
root        4774  0.0  0.0   9388  6024 pts/0    S    14:33   0:00  |   |   |       \_ -bash
root       41985  0.0  0.0  26140 20208 pts/0    S+   15:23   0:00  |   |   |           \_ /nix/store/kp6p38x6zb21n7gdlnp9nsm2aagq7sg2-python3-3.13.17/bin/python3.13 /nix/store/937nh4iw4w72zxvhdiw3hdxjs788mgib-nixos-rebuild-ng-26.05/bin/.nixos-rebuild-wrapped switch
root       42054  1.2  1.5 2948348 1015536 pts/0 Sl+  15:23   0:07  |   |   |               \_ nix-build <nixpkgs/nixos> --attr config.system.build.toplevel --no-out-link
nixbld1    42124  0.0  0.0   4472  3944 ?        Ss   15:23   0:00  |   |   |                   \_ bash -e /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh /nix/store/vvlgjnnch92k53af32iwim3d7jdxai3y-builder.sh
nixbld1    42270  0.4  0.0 162564 12252 ?        S    15:25   0:02  |   |   |                       \_ curl --location --max-redirs 20 --retry 3 --retry-all-errors --continue-at - --disable-epsv --cookie-jar cookies --user-agent curl/8.23.0 Nixpkgs/26.05 --insecure -C - --fail https://web.archive.org/web/20190526190814/http://registrationcenter-download.intel.com/akdlm/irc_nas/11396/SRB5.0_linux64.zip --output /build/file
```
```
[root@workstation:~]# time nixos-rebuild switch
building the system configuration...
these 29 derivations will be built:
  /nix/store/bkzrnbfh1vbmsd77s98lf5in6q7n4wya-source.drv
  /nix/store/ncdb2xcm5j5fgjzacf9n4mj29l8ph47a-intel-ocl-5.0-63503.drv
  /nix/store/pk9la6jh5hybwkd4cd91wfb5dp49cvx1-steam-run-1.0.0.85-fhsenv-rootfs.drv
  /nix/store/00abf95q4ldj1jaqh6pd1320wj95fj0s-steam-run-1.0.0.85-bwrap.drv
  /nix/store/i4frimrr7jmsgy74mnixkjw9mddn50qw-graphics-drivers.drv
  /nix/store/c6dipwsa1ni460r7x7454gpb04bd8r6h-graphics-driver.conf.drv
  /nix/store/2y2005c2r73dnbrg5qwzlw833k4h8bnv-tmpfiles.d.drv
  /nix/store/liird8xvzj7gsgq25s87dvbjn6zwx8x2-steam-run-1.0.0.85.drv
  /nix/store/cwzbsh29m9dgaphv4k9g09gqs9lyddaf-steam-1.0.0.85-fhsenv-rootfs.drv
  /nix/store/ms1nxwjpncn7y92iv502sh6yin3vxrwv-steam-1.0.0.85-bwrap.drv
  /nix/store/qp0y3lzw3dlzbp8am6jf86zlnp2gvnl2-steam-1.0.0.85.drv
  /nix/store/6fxqw6sbf8hn9z5d560xdj9c93ycnwka-system-path.drv
  /nix/store/6nfr9b42cdrgzls73qrh3cp2180haad2-set-environment.drv
  /nix/store/4nw2xhif4ap0apgjklkb77xjwb68piyp-etc-profile.drv
  /nix/store/fw6lgc4d8qpai5r1a3zj6nzz3z20hdpw-etc-pam-environment.drv
  /nix/store/wz3cs0i370dbq60iql2pk2d79hgpafc5-dbus-1.drv
  /nix/store/wnd3cr609xm1fr9d2wzz7ppbrcln426l-X-Restart-Triggers-dbus-broker.drv
  /nix/store/7r09bqill8wf72zkbidka4k5wqvx50iv-unit-dbus-broker.service.drv
  /nix/store/gj9f88zlijz1743dip2yl85qbkqfwnxb-user-units.drv
  /nix/store/b9qv6wm84wb429kpd04jvmcn517b8krh-unit-accounts-daemon.service.drv
  /nix/store/z50piib71fjm9x160l0bd868s0h6w45q-X-Restart-Triggers-systemd-tmpfiles-resetup.drv
  /nix/store/jmxl04m0fc6399ck2pv6wypf5d9l43ii-unit-systemd-tmpfiles-resetup.service.drv
  /nix/store/vvlyl9sgzi8ffirp8vfmxlc4z5jq7gyx-unit-dbus-broker.service.drv
  /nix/store/fs84yjyg73dr89x3imiy3dr3x4h36bf7-X-Restart-Triggers-polkit.drv
  /nix/store/zc9dy782mp41gwlswv5va59pqmnq69ch-unit-polkit.service.drv
  /nix/store/nvkwagxjjky6qsi4222r72vyv940z203-system-units.drv
  /nix/store/4dv31l9n8xb8cgkp8r89s3dpalikxsw4-etc.drv
  /nix/store/my649xkmiwqcq86smcy0zjfv9r9ik98k-activate.drv
  /nix/store/ph6hn1xzdy892cwal6sq1zzyhdldfjw9-nixos-system-workstation-26.05.13627.c56a87d8e41c.drv
building '/nix/store/bkzrnbfh1vbmsd77s98lf5in6q7n4wya-source.drv'...
structuredAttrs is enabled

trying https://registrationcenter-download.intel.com/akdlm/irc_nas/11396/SRB5.0_linux64.zip
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
  0      0   0      0   0      0      0      0           00:11              0
curl: (22) The requested URL returned error: 403
Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.
  0      0   0      0   0      0      0      0           00:11              0
curl: (22) The requested URL returned error: 403
Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.
  0      0   0      0   0      0      0      0           00:11              0
curl: (22) The requested URL returned error: 403
Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.
  0      0   0      0   0      0      0      0           00:11              0
curl: (22) The requested URL returned error: 403

trying http://registrationcenter-download.intel.com/akdlm/irc_nas/11396/SRB5.0_linux64.zip
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0           00:11              0
curl: (22) The requested URL returned error: 403
Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.
  0      0   0      0   0      0      0      0           00:12              0
curl: (22) The requested URL returned error: 403
Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.
  0      0   0      0   0      0      0      0           00:11              0
curl: (22) The requested URL returned error: 403
Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.
  0      0   0      0   0      0      0      0           00:11              0
curl: (22) The requested URL returned error: 403

trying https://web.archive.org/web/20190526190814/http://registrationcenter-download.intel.com/akdlm/irc_nas/11396/SRB5.0_linux64.zip
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
100 92.95M 100 92.95M   0      0  94346      0   17:13   17:13          55404
unpacking source archive /build/SRB5.0_linux64.zip
building '/nix/store/ncdb2xcm5j5fgjzacf9n4mj29l8ph47a-intel-ocl-5.0-63503.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/8bq6xvbyhv829y7jzqj5iy9cdd8866w7-source
source root is .
./etc/OpenCL
./etc/OpenCL/vendors
./etc/OpenCL/vendors/intel.icd
./etc/ld.so.conf.d/libintelopencl.conf
./opt/intel
./opt/intel/opencl
./opt/intel/opencl/LICENSE
./opt/intel/opencl/NOTICES
./opt/intel/opencl/igdclbif.bin
./opt/intel/opencl/kernel-4.4-xcode.patch
./opt/intel/opencl/kernel-4.7.patch
./opt/intel/opencl/libIntelOpenCL.so
./opt/intel/opencl/libOpenCL.so
./opt/intel/opencl/libOpenCL.so.1
./opt/intel/opencl/libcommon_clang.so
./opt/intel/opencl/libcommon_clang_legacy.so
./opt/intel/opencl/libiga64.so
./opt/intel/opencl/libigdbcl.so
./opt/intel/opencl/libigdccl.so
./opt/intel/opencl/libigdfcl.so
./opt/intel/opencl/libigdfcl_legacy.so
./opt/intel/opencl/libigdmcl.so
./opt/intel/opencl/libigdrcl.so
./opt/intel/opencl/libmd.so
307226 blocks
./opt/intel/opencl/__ocl_svml_e9.so
./opt/intel/opencl/__ocl_svml_h8.so
./opt/intel/opencl/__ocl_svml_l9.so
./opt/intel/opencl/clbltfne9.rtl
./opt/intel/opencl/clbltfne9_img_cbk.o
./opt/intel/opencl/clbltfne9_img_cbk.rtl
./opt/intel/opencl/clbltfnh8.rtl
./opt/intel/opencl/clbltfnh8_img_cbk.o
./opt/intel/opencl/clbltfnh8_img_cbk.rtl
./opt/intel/opencl/clbltfnl9.rtl
./opt/intel/opencl/clbltfnl9_img_cbk.o
./opt/intel/opencl/clbltfnl9_img_cbk.rtl
./opt/intel/opencl/clbltfnshared.rtl
./opt/intel/opencl/libOclCpuBackEnd.so
./opt/intel/opencl/libcl_logger.so
./opt/intel/opencl/libclang_compiler.so
./opt/intel/opencl/libcpu_device.so
./opt/intel/opencl/libintelocl.so
./opt/intel/opencl/libtask_executor.so
./opt/intel/opencl/libtbb.so
./opt/intel/opencl/libtbb.so.2
./opt/intel/opencl/libtbbmalloc.so
./opt/intel/opencl/libtbbmalloc.so.2
105967 blocks
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503
shrinking /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503/lib/intel-ocl/libtbb.so.2
shrinking /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503/lib/intel-ocl/libcommon_clang_legacy.so
shrinking /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503/lib/intel-ocl/libigdmcl.so
shrinking /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503/lib/intel-ocl/libigdrcl.so
shrinking /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503/lib/intel-ocl/__ocl_svml_e9.so
shrinking /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503/lib/intel-ocl/libcpu_device.so
shrinking /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503/lib/intel-ocl/clbltfne9_img_cbk.o
patchelf: wrong ELF type
shrinking /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503/lib/intel-ocl/clbltfnl9_img_cbk.o
patchelf: wrong ELF type
shrinking /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503/lib/intel-ocl/__ocl_svml_l9.so
shrinking /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503/lib/intel-ocl/libtbb.so
shrinking /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503/lib/intel-ocl/libOclCpuBackEnd.so
shrinking /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503/lib/intel-ocl/libtbbmalloc.so
shrinking /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503/lib/intel-ocl/libigdccl.so
shrinking /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503/lib/intel-ocl/libIntelOpenCL.so
shrinking /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503/lib/intel-ocl/__ocl_svml_h8.so
shrinking /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503/lib/intel-ocl/libintelocl.so
shrinking /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503/lib/intel-ocl/libtask_executor.so
shrinking /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503/lib/intel-ocl/libmd.so
shrinking /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503/lib/intel-ocl/libcommon_clang.so
shrinking /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503/lib/intel-ocl/libigdbcl.so
shrinking /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503/lib/intel-ocl/libcl_logger.so
shrinking /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503/lib/intel-ocl/libclang_compiler.so
shrinking /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503/lib/intel-ocl/libiga64.so
shrinking /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503/lib/intel-ocl/libigdfcl_legacy.so
shrinking /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503/lib/intel-ocl/igdclbif.bin
patchelf: unsupported ELF version
shrinking /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503/lib/intel-ocl/clbltfnh8_img_cbk.o
patchelf: wrong ELF type
shrinking /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503/lib/intel-ocl/libigdfcl.so
shrinking /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503/lib/intel-ocl/libtbbmalloc.so.2
checking for references to /build/ in /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503...
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: unsupported ELF version
patching script interpreter paths in /nix/store/3q4jip4n9vhasa57akpkip607a28qb3q-intel-ocl-5.0-63503
building '/nix/store/i4frimrr7jmsgy74mnixkjw9mddn50qw-graphics-drivers.drv'...
building '/nix/store/cwzbsh29m9dgaphv4k9g09gqs9lyddaf-steam-1.0.0.85-fhsenv-rootfs.drv'...
building '/nix/store/pk9la6jh5hybwkd4cd91wfb5dp49cvx1-steam-run-1.0.0.85-fhsenv-rootfs.drv'...
structuredAttrs is enabled
created 235 symlinks in user environment
structuredAttrs is enabled
building '/nix/store/c6dipwsa1ni460r7x7454gpb04bd8r6h-graphics-driver.conf.drv'...
structuredAttrs is enabled
building '/nix/store/2y2005c2r73dnbrg5qwzlw833k4h8bnv-tmpfiles.d.drv'...
building '/nix/store/z50piib71fjm9x160l0bd868s0h6w45q-X-Restart-Triggers-systemd-tmpfiles-resetup.drv'...
building '/nix/store/jmxl04m0fc6399ck2pv6wypf5d9l43ii-unit-systemd-tmpfiles-resetup.service.drv'...
Warning: Schema ?org.gnome.system.locale? has path ?/system/locale/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
Warning: Schema ?org.gnome.system.proxy? has path ?/system/proxy/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
Warning: Schema ?org.gnome.system.proxy.http? has path ?/system/proxy/http/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
Warning: Schema ?org.gnome.system.proxy.https? has path ?/system/proxy/https/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
Warning: Schema ?org.gnome.system.proxy.ftp? has path ?/system/proxy/ftp/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
Warning: Schema ?org.gnome.system.proxy.socks? has path ?/system/proxy/socks/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
building '/nix/store/00abf95q4ldj1jaqh6pd1320wj95fj0s-steam-run-1.0.0.85-bwrap.drv'...
Warning: Schema ?org.gnome.system.locale? has path ?/system/locale/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
Warning: Schema ?org.gnome.system.proxy? has path ?/system/proxy/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
Warning: Schema ?org.gnome.system.proxy.http? has path ?/system/proxy/http/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
Warning: Schema ?org.gnome.system.proxy.https? has path ?/system/proxy/https/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
Warning: Schema ?org.gnome.system.proxy.ftp? has path ?/system/proxy/ftp/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
Warning: Schema ?org.gnome.system.proxy.socks? has path ?/system/proxy/socks/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
building '/nix/store/ms1nxwjpncn7y92iv502sh6yin3vxrwv-steam-1.0.0.85-bwrap.drv'...
building '/nix/store/liird8xvzj7gsgq25s87dvbjn6zwx8x2-steam-run-1.0.0.85.drv'...
building '/nix/store/qp0y3lzw3dlzbp8am6jf86zlnp2gvnl2-steam-1.0.0.85.drv'...
building '/nix/store/6fxqw6sbf8hn9z5d560xdj9c93ycnwka-system-path.drv'...
structuredAttrs is enabled
created 18929 symlinks in user environment
install-info: warning: no info dir entry in `/nix/store/z2ia3ab80j43vn1vcbj78j3mf4qm7lai-system-path/share/info/gawknotes.info'
building '/nix/store/fs84yjyg73dr89x3imiy3dr3x4h36bf7-X-Restart-Triggers-polkit.drv'...
building '/nix/store/wz3cs0i370dbq60iql2pk2d79hgpafc5-dbus-1.drv'...
building '/nix/store/fw6lgc4d8qpai5r1a3zj6nzz3z20hdpw-etc-pam-environment.drv'...
building '/nix/store/6nfr9b42cdrgzls73qrh3cp2180haad2-set-environment.drv'...
building '/nix/store/b9qv6wm84wb429kpd04jvmcn517b8krh-unit-accounts-daemon.service.drv'...
building '/nix/store/wnd3cr609xm1fr9d2wzz7ppbrcln426l-X-Restart-Triggers-dbus-broker.drv'...
building '/nix/store/4nw2xhif4ap0apgjklkb77xjwb68piyp-etc-profile.drv'...
building '/nix/store/zc9dy782mp41gwlswv5va59pqmnq69ch-unit-polkit.service.drv'...
building '/nix/store/7r09bqill8wf72zkbidka4k5wqvx50iv-unit-dbus-broker.service.drv'...
building '/nix/store/vvlyl9sgzi8ffirp8vfmxlc4z5jq7gyx-unit-dbus-broker.service.drv'...
building '/nix/store/gj9f88zlijz1743dip2yl85qbkqfwnxb-user-units.drv'...
building '/nix/store/nvkwagxjjky6qsi4222r72vyv940z203-system-units.drv'...
building '/nix/store/4dv31l9n8xb8cgkp8r89s3dpalikxsw4-etc.drv'...
building '/nix/store/my649xkmiwqcq86smcy0zjfv9r9ik98k-activate.drv'...
building '/nix/store/ph6hn1xzdy892cwal6sq1zzyhdldfjw9-nixos-system-workstation-26.05.13627.c56a87d8e41c.drv'...
structuredAttrs is enabled
Checking switch inhibitors... done
stopping the following units: accounts-daemon.service, acpid.service, avahi-daemon.service, avahi-daemon.socket, colord.service, kmod-static-nodes.service, logrotate-checkconf.service, ModemManager.service, network-local-commands.service, NetworkManager-wait-online.service, NetworkManager.service, nixos-sysfs@sys-module-zswap-parameters-accept_threshold_percent.service, nixos-sysfs@sys-module-zswap-parameters-compressor.service, nixos-sysfs@sys-module-zswap-parameters-enabled.service, nixos-sysfs@sys-module-zswap-parameters-max_pool_percent.service, nixos-sysfs@sys-module-zswap-parameters-shrinker_enabled.service, nscd.service, plymouth-quit-wait.service, plymouth-read-write.service, power-profiles-daemon.service, resolvconf.service, rtkit-daemon.service, systemd-ask-password-plymouth.service, systemd-fsck-root.service, systemd-machined.service, systemd-modules-load.service, systemd-oomd.service, systemd-oomd.socket, systemd-sysctl.service, systemd-timesyncd.service, systemd-vconsole-setup.service, udisks2.service, upower.service
NOT restarting the following changed units: bluetooth.service, display-manager.service, plymouth-start.service, post-boot.service, systemd-fsck@dev-disk-by\x2duuid-622E\x2dEEFB.service, systemd-journal-flush.service, systemd-logind.service, systemd-random-seed.service, systemd-remount-fs.service, systemd-update-utmp.service, systemd-user-sessions.service, user-runtime-dir@1000.service, user@1000.service
activating the configuration...
setting up /etc...
restarting systemd...
reloading user units for davidak...
stopping the following user units: at-spi-dbus-bus.service, dconf.service, evolution-addressbook-factory.service, evolution-alarm-notify.service, evolution-calendar-factory.service, evolution-source-registry.service, gcr-ssh-agent.service, gcr-ssh-agent.socket, gvfs-afc-volume-monitor.service, gvfs-daemon.service, gvfs-goa-volume-monitor.service, gvfs-gphoto2-volume-monitor.service, gvfs-metadata.service, gvfs-mtp-volume-monitor.service, gvfs-udisks2-volume-monitor.service, localsearch-3.service, org.freedesktop.IBus.session.GNOME.service, pipewire-pulse.service, pipewire-pulse.socket, pipewire.service, pipewire.socket, wireplumber.service, xdg-desktop-portal-gnome.service, xdg-desktop-portal-gtk.service, xdg-desktop-portal.service, xdg-document-portal.service, xdg-permission-store.service
NOT restarting the following user units: gnome-session-manager@gnome.service, gnome-session-monitor.service, org.gnome.SettingsDaemon.A11ySettings.service, org.gnome.SettingsDaemon.Color.service, org.gnome.SettingsDaemon.Datetime.service, org.gnome.SettingsDaemon.Housekeeping.service, org.gnome.SettingsDaemon.Keyboard.service, org.gnome.SettingsDaemon.MediaKeys.service, org.gnome.SettingsDaemon.Power.service, org.gnome.SettingsDaemon.PrintNotifications.service, org.gnome.SettingsDaemon.Rfkill.service, org.gnome.SettingsDaemon.ScreensaverProxy.service, org.gnome.SettingsDaemon.Sharing.service, org.gnome.SettingsDaemon.Smartcard.service, org.gnome.SettingsDaemon.Sound.service, org.gnome.SettingsDaemon.UsbProtection.service, org.gnome.SettingsDaemon.Wwan.service, org.gnome.SettingsDaemon.XSettings.service, org.gnome.Shell@user.service, systemd-tmpfiles-setup.service
reloading the following user units: dbus-broker.service
starting the following user units: at-spi-dbus-bus.service, dconf.service, evolution-addressbook-factory.service, evolution-alarm-notify.service, evolution-calendar-factory.service, evolution-source-registry.service, gcr-ssh-agent.socket, gvfs-afc-volume-monitor.service, gvfs-daemon.service, gvfs-goa-volume-monitor.service, gvfs-gphoto2-volume-monitor.service, gvfs-metadata.service, gvfs-mtp-volume-monitor.service, gvfs-udisks2-volume-monitor.service, localsearch-3.service, org.freedesktop.IBus.session.GNOME.service, pipewire-pulse.socket, pipewire.socket, wireplumber.service, xdg-desktop-portal-gnome.service, xdg-desktop-portal-gtk.service, xdg-desktop-portal.service, xdg-document-portal.service, xdg-permission-store.service
restarting the following user units: nixos-activation.service
restarting sysinit-reactivation.target
reloading the following units: dbus-broker.service, firewall.service, reload-systemd-vconsole-setup.service
restarting the following units: polkit.service, systemd-journald.service, systemd-udevd.service, wpa_supplicant.service
starting the following units: accounts-daemon.service, acpid.service, avahi-daemon.socket, colord.service, kmod-static-nodes.service, logrotate-checkconf.service, ModemManager.service, network-local-commands.service, NetworkManager-wait-online.service, NetworkManager.service, nixos-sysfs@sys-module-zswap-parameters-accept_threshold_percent.service, nixos-sysfs@sys-module-zswap-parameters-compressor.service, nixos-sysfs@sys-module-zswap-parameters-enabled.service, nixos-sysfs@sys-module-zswap-parameters-max_pool_percent.service, nixos-sysfs@sys-module-zswap-parameters-shrinker_enabled.service, nscd.service, plymouth-quit-wait.service, plymouth-read-write.service, power-profiles-daemon.service, resolvconf.service, rtkit-daemon.service, systemd-ask-password-plymouth.service, systemd-fsck-root.service, systemd-machined.service, systemd-modules-load.service, systemd-oomd.socket, systemd-sysctl.service, systemd-timesyncd.service, systemd-vconsole-setup.service, udisks2.service, upower.service
the following new units were started: flatpak-repo.service, NetworkManager-dispatcher.service, sysinit-reactivation.target, systemd-ask-password-console.path, systemd-hostnamed.service, systemd-rfkill.service, systemd-tmpfiles-resetup.service
Done. The new configuration is /nix/store/zi28zzk2pyscy87ybr9qwp42p1abvk1n-nixos-system-workstation-26.05.13627.c56a87d8e41c

real	19m42,421s
user	0m21,108s
sys	0m14,995s
```
