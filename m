From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xen: Cannot boot a UEFI DomU
Date: Mon, 03 Nov 2025 11:00:33 +0000
Message-ID: <458070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458070
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Operating systems in HVM DomUs cannot boot if `firmware = "ovmf"` is set.

### Steps to reproduce

`xl create` the following configuration:
```
name = "hvm-test"
type = "hvm"
firmware = "ovmf"
memory = 4096
vcpus = 2
disk = [ "/dev/pool/test-guest,raw,xvda,w" ]
vif = [ "bridge=xenbr0,mac=00:16:3e:57:7b:de,script=vif-openvswitch" ]
vnc = 1
vncdisplay = 1
vnclisten = "0.0.0.0"
```
### Expected behaviour

The OS or installation disk can boot.

### Screenshots

_No response_

### Relevant log output
```console
[root@xen-dom0:~]# xl -vvvv create -c hvm-test.cfg
Parsing config from hvm-test.cfg
libxl: debug: libxl_create.c:2140:do_domain_create: ao 0x5630e457dcc0: create: how=(nil) callback=(nil) poller=0x5630e457c460
libxl: detail: libxl_create.c:671:libxl__domain_make: passthrough: disabled
libxl: detail: libxl_create.c:680:libxl__domain_make: altp2m: disabled
libxl: debug: libxl_device.c:443:libxl__device_disk_set_backend: Disk vdev=xvda spec.backend=unknown specification=xen
libxl: debug: libxl_device.c:483:libxl__device_disk_set_backend: Disk vdev=xvda, using backend phy
libxl: debug: libxl_create.c:1395:initiate_domain_create: Domain 175:running bootloader
libxl: debug: libxl_bootloader.c:410:libxl__bootloader_run: Domain 175:not a PV/PVH domain, skipping bootloader
libxl: debug: libxl_event.c:863:libxl__ev_xswatch_deregister: watch w=0x5630e45788a8: deregister unregistered
domainbuilder: detail: xc_dom_allocate: cmdline="", features=""
domainbuilder: detail: xc_dom_kernel_file: filename="/nix/store/pjk5wif9rl3fnv6va6r7k42pnx7s2pm5-xen-4.20.1/libexec/xen/boot/hvmloader"
domainbuilder: detail: xc_dom_malloc_filemap    : 171 kB
libxl: debug: libxl_dom.c:838:libxl__load_hvm_firmware_module: Loading BIOS: /nix/store/vr5kgjxpkdbxxhgflrsfz5vpnsnsd1q2-OVMF-202508.01-fd/FV/OVMF.fd
domainbuilder: detail: xc_dom_boot_xen_init: ver 4.20, caps xen-3.0-x86_64 hvm-3.0-x86_32 hvm-3.0-x86_32p hvm-3.0-x86_64
domainbuilder: detail: xc_dom_parse_image: called
domainbuilder: detail: xc_dom_find_loader: trying multiboot-binary loader ...
domainbuilder: detail: loader probe failed
domainbuilder: detail: xc_dom_find_loader: trying HVM-generic loader ...
domainbuilder: detail: loader probe OK
xc: detail: ELF: phdr: paddr=0x100000 memsz=0x304a0
xc: detail: ELF: memory: 0x100000 -> 0x1304a0
domainbuilder: detail: xc_dom_compat_check: supported guest type: xen-3.0-x86_64
domainbuilder: detail: xc_dom_compat_check: supported guest type: hvm-3.0-x86_32 <= matches
domainbuilder: detail: xc_dom_compat_check: supported guest type: hvm-3.0-x86_32p
domainbuilder: detail: xc_dom_compat_check: supported guest type: hvm-3.0-x86_64
domainbuilder: detail: xc_dom_mem_init: mem 4088 MB, pages 0xff800 pages, 4k each
domainbuilder: detail: xc_dom_mem_init: 0xff800 pages
domainbuilder: detail: xc_dom_boot_mem_init: called
domainbuilder: detail: range: start=0x0 end=0xf0000000
domainbuilder: detail: range: start=0x100000000 end=0x10f800000
xc: detail: PHYSICAL MEMORY ALLOCATION:
xc: detail:   4KB PAGES: 0x0000000000000200
xc: detail:   2MB PAGES: 0x00000000000003fb
xc: detail:   1GB PAGES: 0x0000000000000002
domainbuilder: detail: xc_dom_build_image: called
domainbuilder: detail: xc_dom_pfn_to_ptr_retcount: domU mapping: pfn 0x100+0x31 at 0x7f2ea8521000
domainbuilder: detail: xc_dom_alloc_segment:   kernel       : 0x100000 -> 0x1304a0  (pfn 0x100 + 0x31 pages)
xc: detail: ELF: phdr 0 at 0x7f2ea84f0000 -> 0x7f2ea85199a0
domainbuilder: detail: xc_dom_pfn_to_ptr_retcount: domU mapping: pfn 0x131+0x400 at 0x7f2ea8000000
domainbuilder: detail: xc_dom_alloc_segment:   System Firmware module : 0x131000 -> 0x531000  (pfn 0x131 + 0x400 pages)
domainbuilder: detail: xc_dom_pfn_to_ptr_retcount: domU mapping: pfn 0x531+0x1 at 0x7f2ea8520000
domainbuilder: detail: xc_dom_alloc_segment:   HVM start info : 0x531000 -> 0x5318a8  (pfn 0x531 + 0x1 pages)
domainbuilder: detail: xc_dom_build_image  : virt_alloc_end : 0x532000
domainbuilder: detail: xc_dom_build_image  : virt_pgtab_end : 0x0
domainbuilder: detail: xc_dom_boot_image: called
domainbuilder: detail: domain builder memory footprint
domainbuilder: detail:    allocated
domainbuilder: detail:       malloc             : 28912 bytes
domainbuilder: detail:       anon mmap          : 0 bytes
domainbuilder: detail:    mapped
domainbuilder: detail:       file mmap          : 171 kB
domainbuilder: detail:       domU mmap          : 4296 kB
domainbuilder: detail: vcpu_hvm: called
domainbuilder: detail: xc_dom_set_gnttab_entry: d175 gnt[0] -> d0 0xfefff
domainbuilder: detail: xc_dom_set_gnttab_entry: d175 gnt[1] -> d0 0xfeffc
domainbuilder: detail: xc_dom_release: called
libxl: debug: libxl_device.c:443:libxl__device_disk_set_backend: Disk vdev=xvda spec.backend=phy specification=xen
libxl: debug: libxl_event.c:812:libxl__ev_xswatch_register: watch w=0x5630e4571710 wpath=/local/domain/0/backend/vbd/175/51712/state token=3/0: register slotnum=3
libxl: debug: libxl_create.c:2179:do_domain_create: ao 0x5630e457dcc0: inprogress: poller=0x5630e457c460, flags=i
libxl: debug: libxl_event.c:750:watchfd_callback: watch w=0x5630e4571710 wpath=/local/domain/0/backend/vbd/175/51712/state token=3/0: event epath=/local/domain/0/backend/vbd/175/51712/state
libxl: debug: libxl_event.c:1054:devstate_callback: backend /local/domain/0/backend/vbd/175/51712/state wanted state 2 still waiting state 1
libxl: debug: libxl_event.c:750:watchfd_callback: watch w=0x5630e4571710 wpath=/local/domain/0/backend/vbd/175/51712/state token=3/0: event epath=/local/domain/0/backend/vbd/175/51712/state
libxl: debug: libxl_event.c:1051:devstate_callback: backend /local/domain/0/backend/vbd/175/51712/state wanted state 2 ok
libxl: debug: libxl_event.c:849:libxl__ev_xswatch_deregister: watch w=0x5630e4571710 wpath=/local/domain/0/backend/vbd/175/51712/state token=3/0: deregister slotnum=3
libxl: debug: libxl_device.c:1181:device_backend_callback: Domain 175:calling device_backend_cleanup
libxl: debug: libxl_event.c:863:libxl__ev_xswatch_deregister: watch w=0x5630e4571710: deregister unregistered
libxl: debug: libxl_linux.c:194:libxl__hotplug_disk: Domain 175:Args and environment ready
libxl: debug: libxl_device.c:1283:device_hotplug: Domain 175:calling hotplug script: /etc/xen/scripts/block add
libxl: debug: libxl_device.c:1284:device_hotplug: Domain 175:extra args:
libxl: debug: libxl_device.c:1292:device_hotplug: Domain 175:env:
libxl: debug: libxl_device.c:1299:device_hotplug: Domain 175:   script: /etc/xen/scripts/block
libxl: debug: libxl_device.c:1299:device_hotplug: Domain 175:   XENBUS_TYPE: vbd
libxl: debug: libxl_device.c:1299:device_hotplug: Domain 175:   XENBUS_PATH: backend/vbd/175/51712
libxl: debug: libxl_device.c:1299:device_hotplug: Domain 175:   XENBUS_BASE_PATH: backend
libxl: debug: libxl_aoutils.c:593:libxl__async_exec_start: forking to execute: /etc/xen/scripts/block add
libxl: debug: libxl_event.c:863:libxl__ev_xswatch_deregister: watch w=0x5630e4571810: deregister unregistered
libxl: debug: libxl_linux.c:212:libxl__get_hotplug_script_info: Domain 175:num_exec 1, not running hotplug scripts
libxl: debug: libxl_device.c:1268:device_hotplug: Domain 175:No hotplug script to execute
libxl: debug: libxl_event.c:863:libxl__ev_xswatch_deregister: watch w=0x5630e4571810: deregister unregistered
libxl: debug: libxl_dm.c:179:libxl__domain_get_device_model_uid: Domain 175:dm_restrict disabled, starting QEMU as root
libxl: debug: libxl_qmp.c:1884:libxl__ev_qmp_send: Domain 175: ev 0x5630e4578bb8, cmd 'query-command-line-options'
libxl: debug: libxl_qmp.c:1324:qmp_ev_lock_aquired: Domain 175:Connecting to /var/run/xen/qmp-libxl-175
libxl: debug: libxl_event.c:812:libxl__ev_xswatch_register: watch w=0x5630e4578ba0 wpath=/dev/null token=3/1: register slotnum=3
libxl: debug: libxl_event.c:750:watchfd_callback: watch w=0x5630e4578ba0 wpath=/dev/null token=3/1: event epath=/dev/null
libxl: debug: libxl_exec.c:407:spawn_watch_event: domain 175 qemu command line probe: spawn watch p=(null)
libxl: debug: libxl_qmp.c:1699:qmp_ev_handle_message: Domain 175:QEMU version: 10.1.2
libxl: debug: libxl_qmp.c:1884:libxl__ev_qmp_send: Domain 175: ev 0x5630e4578bb8, cmd 'quit'
libxl: debug: libxl_qmp.c:1920:libxl__ev_qmp_dispose: Domain 175: ev 0x5630e4578bb8
libxl: debug: libxl_event.c:849:libxl__ev_xswatch_deregister: watch w=0x5630e4578ba0 wpath=/dev/null token=3/1: deregister slotnum=3
libxl: debug: libxl_exec.c:127:libxl_report_child_exitstatus: domain 175 qemu command line probe (dying as expected) [47184] died due to fatal signal Killed
libxl: debug: libxl_event.c:863:libxl__ev_xswatch_deregister: watch w=0x5630e4578ba0: deregister unregistered
libxl: debug: libxl_qmp.c:1920:libxl__ev_qmp_dispose: Domain 175: ev 0x5630e4578bb8
libxl: debug: libxl_aoutils.c:649:libxl__kill_xs_path: qemu command-line probe signaled
libxl: debug: libxl_disk.c:1687:libxl__device_disk_find_local_path: Directly accessing local RAW disk /dev/pool/test-guest
libxl: debug: libxl_dm.c:3262:device_model_launch: Domain 175:Spawning device-model /run/current-system/sw/bin/qemu-system-i386 with arguments:
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  /run/current-system/sw/bin/qemu-system-i386
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  -xen-domid
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  175
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  -no-shutdown
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  -chardev
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  socket,id=libxl-cmd,path=/var/run/xen/qmp-libxl-175,server=on,wait=off
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  -mon
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  chardev=libxl-cmd,mode=control
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  -chardev
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  socket,id=libxenstat-cmd,path=/var/run/xen/qmp-libxenstat-175,server=on,wait=off
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  -mon
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  chardev=libxenstat-cmd,mode=control
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  -nodefaults
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  -no-user-config
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  -name
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  hvm-test
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  -vnc
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  0.0.0.0:1,to=99
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  -display
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  none
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  -device
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  cirrus-vga,vgamem_mb=8
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  -boot
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  order=cda
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  -smp
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  2,maxcpus=2
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  -net
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  none
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  -machine
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  xenfv,suppress-vmdesc=on
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  -m
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  4088
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  -drive
libxl: debug: libxl_dm.c:3264:device_model_launch: Domain 175:  file=/dev/pool/test-guest,if=ide,index=0,media=disk,format=raw,cache=writeback
libxl: debug: libxl_dm.c:3266:device_model_launch: Domain 175:Spawning device-model /run/current-system/sw/bin/qemu-system-i386 with additional environment:
libxl: debug: libxl_dm.c:3268:device_model_launch: Domain 175:  XEN_DOMAIN_ID=175
libxl: debug: libxl_event.c:812:libxl__ev_xswatch_register: watch w=0x5630e4578ba0 wpath=/local/domain/0/device-model/175/state token=3/2: register slotnum=3
libxl: debug: libxl_event.c:750:watchfd_callback: watch w=0x5630e4578ba0 wpath=/local/domain/0/device-model/175/state token=3/2: event epath=/local/domain/0/device-model/175/state
libxl: debug: libxl_exec.c:407:spawn_watch_event: domain 175 device model: spawn watch p=(null)
libxl: debug: libxl_event.c:750:watchfd_callback: watch w=0x5630e4578ba0 wpath=/local/domain/0/device-model/175/state token=3/2: event epath=/local/domain/0/device-model/175/state
libxl: debug: libxl_exec.c:407:spawn_watch_event: domain 175 device model: spawn watch p=running
libxl: debug: libxl_event.c:849:libxl__ev_xswatch_deregister: watch w=0x5630e4578ba0 wpath=/local/domain/0/device-model/175/state token=3/2: deregister slotnum=3
libxl: debug: libxl_exec.c:127:libxl_report_child_exitstatus: domain 175 device model (dying as expected) [47188] died due to fatal signal Killed
libxl: debug: libxl_event.c:863:libxl__ev_xswatch_deregister: watch w=0x5630e4578ba0: deregister unregistered
libxl: debug: libxl_qmp.c:1884:libxl__ev_qmp_send: Domain 175: ev 0x5630e4578bb8, cmd 'query-chardev'
libxl: debug: libxl_qmp.c:1324:qmp_ev_lock_aquired: Domain 175:Connecting to /var/run/xen/qmp-libxl-175
libxl: debug: libxl_qmp.c:1699:qmp_ev_handle_message: Domain 175:QEMU version: 10.1.2
libxl: debug: libxl_qmp.c:1884:libxl__ev_qmp_send: Domain 175: ev 0x5630e4578bb8, cmd 'query-vnc'
libxl: debug: libxl_qmp.c:1920:libxl__ev_qmp_dispose: Domain 175: ev 0x5630e4578bb8
libxl: debug: libxl_event.c:812:libxl__ev_xswatch_register: watch w=0x5630e457a2e0 wpath=/local/domain/175/console/tty token=3/3: register slotnum=3
libxl: debug: libxl_event.c:750:watchfd_callback: watch w=0x5630e457a2e0 wpath=/local/domain/175/console/tty token=3/3: event epath=/local/domain/175/console/tty
libxl: debug: libxl_event.c:2413:libxl__ao_progress_report: ao 0x5630e457dcc0: progress report: callback queued aop=0x5630e45bd1b0
libxl: debug: libxl_event.c:849:libxl__ev_xswatch_deregister: watch w=0x5630e457a2e0 wpath=/local/domain/175/console/tty token=3/3: deregister slotnum=3
libxl: debug: libxl_event.c:863:libxl__ev_xswatch_deregister: watch w=0x5630e457a2e0: deregister unregistered
libxl: debug: libxl_event.c:2067:libxl__ao_complete: ao 0x5630e457dcc0: complete, rc=0
libxl: debug: libxl_event.c:1598:egc_run_callbacks: ao 0x5630e457dcc0: progress report: callback aop=0x5630e45bd1b0
libxl: debug: libxl_event.c:2036:libxl__ao__destroy: ao 0x5630e457dcc0: destroy
libxl: debug: libxl_domain.c:700:libxl_domain_unpause: Domain 175:ao 0x5630e457f5d0: create: how=(nil) callback=(nil) poller=0x5630e457c460
                   libxl: debug: libxl_qmp.c:1884:libxl__ev_qmp_send: Domain 175: ev 0x5630e45bb348, cmd 'cont'
                                                                                                               libxl: debug: libxl_qmp.c:1324:qmp_ev_lock_aquired: Domain 175:Connecting to /var/run/xen/qmp-libxl-175
                                                                                              libxl: debug: libxl_domain.c:708:libxl_domain_unpause: Domain 175:ao 0x5630e457f5d0: inprogress: poller=0x5630e457c460, flags=i
                                                                                                     libxl: debug: libxl_qmp.c:1699:qmp_ev_handle_message: Domain 175:QEMU version: 10.1.2
                                                                  libxl: debug: libxl_qmp.c:1920:libxl__ev_qmp_dispose: Domain 175: ev 0x5630e45bb348
                             libxl: debug: libxl_event.c:863:libxl__ev_xswatch_deregister: watch w=0x5630e45bb4b8: deregister unregistered
                  libxl: debug: libxl_event.c:2067:libxl__ao_complete: ao 0x5630e457f5d0: complete, rc=0
                                                                                                        libxl: debug: libxl_event.c:2036:libxl__ao__destroy: ao 0x5630e457f5d0: destroy
                                                               xencall:buffer: debug: total allocations:908 total releases:908
xencall:buffer: debug: current allocations:0 maximum allocations:3
xencall:buffer: debug: cache current size:3
xencall:buffer: debug: cache hits:892 misses:3 toobig:13
xencall:buffer: debug: total allocations:0 total releases:0
xencall:buffer: debug: current allocations:0 maximum allocations:0
xencall:buffer: debug: cache current size:0
xencall:buffer: debug: cache hits:0 misses:0 toobig:0
```
### Additional context

If I boot NixOS installation ISO, it will show:
- "Guest has not initialized the display (yet)." for ~1s (normal behavior before loading OVMF)
- Boot screen with TianoCore logo for ~3s
- Boot menu of NixOS installation disk
Then proceeding with booting will crash the DomU, and make the process a boot loop.

If I boot a pre-built NixOS system, it will show "not initialized" at first, and then TianoCore boot screen, and then the systemd-boot selection menu, selecting "NixOS" will crash it. (The log above is an attempt of this, and the NixOS image is built with the `xen_blkfront` module plus `console=hvc0` kernel parameter, from the log we can't see the booting progress, so it's likely that the DomU crashed before booting the kernel).

If I boot Windows, it will end up with a BSOD `0xc0000225`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.56, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `not found`

### Notify maintainers

@NixOS/xen-project

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/458070
