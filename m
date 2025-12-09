From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: modemmanager: can't find mobile modem - dumps core
Date: Tue, 09 Dec 2025 04:21:34 +0000
Message-ID: <469173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469173
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

After upgrading to 25.11 cannot initialize modem anymore. Downgrading to 25.05 fixes problem. This is Thinkpad X1 Carbon.

### Steps to reproduce

Upgrade working system to nixos 25.11.

Have this config:
```nix
  networking.modemmanager.fccUnlockScripts = [
    {
      id = "14c3:4d75";
      # path = "/home/brian/nix-deploys/14c3";
      path = "${unlock_script}";
    }
  ];

  systemd.services.ModemManager = {
    enable = pkgs.lib.mkForce true;
    path = [
      pkgs.libqmi
      pkgs.gawk
      pkgs.xxd
    ]; # required by fcc-unlock-script
    wantedBy = [
      "multi-user.target"
      "network.target"
    ];
  };
```
### Expected behaviour

Modem should work

### Screenshots

_No response_

### Relevant log output
```console
Dec 09 15:17:35 firebrat systemd[1]: Starting Modem Manager...
Dec 09 15:17:35 firebrat ModemManager[4026]: <msg> ModemManager (version 1.24.0) starting in system bus...
Dec 09 15:17:35 firebrat systemd[1]: Started Modem Manager.
Dec 09 15:17:37 firebrat ModemManager[4026]: <msg> [ttyS0/probe] probe step: start
Dec 09 15:17:37 firebrat ModemManager[4026]: <msg> [ttyS0/probe] probe step: AT custom init open port
Dec 09 15:17:37 firebrat ModemManager[4026]: <msg> [ttyS0/probe] probe step: AT custom init run
Dec 09 15:17:37 firebrat ModemManager[4026]: <msg> [wwan0mbim0/probe] probe step: start
Dec 09 15:17:37 firebrat ModemManager[4026]: <msg> [wwan0mbim0/probe] probe step: MBIM
Dec 09 15:17:37 firebrat ModemManager[4026]: <msg> [wwan0at0/probe] probe step: start
Dec 09 15:17:37 firebrat ModemManager[4026]: <msg> [wwan0at0/probe] probe step: AT open port
Dec 09 15:17:37 firebrat ModemManager[4026]: <msg> [wwan0at0/probe] probe step: AT
Dec 09 15:17:37 firebrat ModemManager[4026]: <msg> [wwan0at0/probe] probe step: AT close port
Dec 09 15:17:37 firebrat ModemManager[4026]: <msg> [wwan0at0/probe] probe step: done
Dec 09 15:17:37 firebrat ModemManager[4026]: <msg> [wwan0mbim0/mbim] Skipping QMI support check in MBIM device
Dec 09 15:17:37 firebrat ModemManager[4026]: <msg> [wwan0mbim0/probe] probe step: done
Dec 09 15:17:39 firebrat ModemManager[4026]: <msg> [base-manager] couldn't check support for device '/sys/devices/pci0000:00/0000:00:14.3': not supported by any plugin
Dec 09 15:17:39 firebrat ModemManager[4026]: <msg> [device /sys/devices/pci0000:00/0000:00:1c.0/0000:08:00.0] creating modem with plugin 'mtk' and '3' ports (1cf8:14c3:4d75)
Dec 09 15:17:39 firebrat ModemManager[4026]: Bail out! ERROR:../src/plugins/fibocom/mm-shared-fibocom.c:78:get_private: assertion failed: (MM_SHARED_FIBOCOM_GET_IFACE (self)->peek_parent_firmware_interface)
Dec 09 15:17:39 firebrat systemd-coredump[4089]: Process 4026 (ModemManager) of user 0 dumped core.

                                                 Module /nix/store/cpsfxjjh8ar85ka6znkjbjyzmvyf1fk4-modemmanager-1.24.0/bin/ModemManager without build-id.
                                                 Module libmm-plugin-wavecom.so without build-id.
                                                 Module libmm-plugin-intel.so without build-id.
                                                 Module libmm-plugin-telit.so without build-id.
                                                 Module libmm-plugin-gosuncn.so without build-id.
                                                 Module libmm-plugin-novatel-lte.so without build-id.
                                                 Module libmm-plugin-simtech.so without build-id.
                                                 Module libmm-plugin-fibocom.so without build-id.
                                                 Module libmm-plugin-thuraya.so without build-id.
                                                 Module libmm-plugin-rolling.so without build-id.
                                                 Module libmm-plugin-tplink.so without build-id.
                                                 Module libmm-plugin-nokia-icera.so without build-id.
                                                 Module libmm-plugin-haier.so without build-id.
                                                 Module libmm-plugin-netprisma.so without build-id.
                                                 Module libmm-plugin-option.so without build-id.
                                                 Module libmm-plugin-generic.so without build-id.
                                                 Module libmm-plugin-qcom-soc.so without build-id.
                                                 Module libmm-plugin-linktop.so without build-id.
                                                 Module libmm-plugin-ublox.so without build-id.
                                                 Module libmm-plugin-zte.so without build-id.
                                                 Module libmm-plugin-option-hso.so without build-id.
                                                 Module libmm-plugin-quectel.so without build-id.
                                                 Module libmm-plugin-iridium.so without build-id.
                                                 Module libmm-plugin-cellient.so without build-id.
                                                 Module libmm-plugin-ericsson-mbm.so without build-id.
                                                 Module libmm-plugin-nokia.so without build-id.
                                                 Module libmm-plugin-sierra-legacy.so without build-id.
                                                 Module libmm-plugin-broadmobi.so without build-id.
                                                 Module libmm-plugin-sierra.so without build-id.
                                                 Module libmm-plugin-pantech.so without build-id.
                                                 Module libmm-plugin-motorola.so without build-id.
                                                 Module libmm-plugin-samsung.so without build-id.
                                                 Module libmm-plugin-dlink.so without build-id.
                                                 Module libmm-plugin-x22x.so without build-id.
                                                 Module libmm-plugin-mtk.so without build-id.
                                                 Module libmm-plugin-anydata.so without build-id.
                                                 Module libmm-plugin-huawei.so without build-id.
                                                 Module libmm-plugin-altair-lte.so without build-id.
                                                 Module libmm-plugin-dell.so without build-id.
                                                 Module libmm-plugin-novatel.so without build-id.
                                                 Module libmm-plugin-foxconn.so without build-id.
                                                 Module libmm-plugin-via.so without build-id.
                                                 Module libmm-plugin-longcheer.so without build-id.
                                                 Module libmm-plugin-mtk-legacy.so without build-id.
                                                 Module libmm-plugin-cinterion.so without build-id.
                                                 Module libmm-shared-sierra.so without build-id.
                                                 Module libmm-shared-option.so without build-id.
                                                 Module libmm-shared-fibocom.so without build-id.
                                                 Module libmm-shared-foxconn.so without build-id.
                                                 Module libmm-shared-xmm.so without build-id.
                                                 Module libmm-shared-quectel.so without build-id.
                                                 Module libmm-shared-novatel.so without build-id.
                                                 Module libmm-shared-telit.so without build-id.
                                                 Module libmm-shared-icera.so without build-id.
                                                 Module libmm-shared-mtk.so without build-id.
                                                 Module libcap.so.2 without build-id.
                                                 Module libffi.so.8 without build-id.
                                                 Module libselinux.so.1 without build-id.
                                                 Module libz.so.1 without build-id.
                                                 Module libpcre2-8.so.0 without build-id.
                                                 Module libpolkit-gobject-1.so.0 without build-id.
                                                 Module libgudev-1.0.so.0 without build-id.
                                                 Module libmbim-glib.so.4 without build-id.
                                                 Module libqrtr-glib.so.0 without build-id.
                                                 Module libqmi-glib.so.5 without build-id.
                                                 Module libmm-glib.so.0 without build-id.
                                                 Stack trace of thread 4026:
                                                 #0  0x00007f4603e9caac __pthread_kill_implementation (libc.so.6 + 0x9caac)
                                                 #1  0x00007f4603e4190e raise (libc.so.6 + 0x4190e)
                                                 #2  0x00007f4603e28942 abort (libc.so.6 + 0x28942)
                                                 #3  0x00007f4604c8d102 g_assertion_message.cold (libglib-2.0.so.0 + 0x24102)
                                                 #4  0x00007f4604cff373 g_assertion_message_expr (libglib-2.0.so.0 + 0x96373)
                                                 #5  0x00007f46013ee3c1 get_private.part.0 (libmm-shared-fibocom.so + 0x63c1)
                                                 #6  0x00007f46013ee6f1 mm_shared_fibocom_create_wwan_port (libmm-shared-fibocom.so + 0x66f1)
                                                 #7  0x00005572b3a0e4dc base_modem_internal_grab_port (/nix/store/cpsfxjjh8ar85ka6znkjbjyzmvyf1fk4-modemmanager-1.24.0/bin/ModemManager + 0x7f4dc)
                                                 #8  0x00005572b3a0e9dd mm_base_modem_grab_port (/nix/store/cpsfxjjh8ar85ka6znkjbjyzmvyf1fk4-modemmanager-1.24.0/bin/ModemManager + 0x7f9dd)
                                                 #9  0x00005572b3a7ba50 mm_plugin_create_modem (/nix/store/cpsfxjjh8ar85ka6znkjbjyzmvyf1fk4-modemmanager-1.24.0/bin/ModemManager + 0xeca50)
                                                 #10 0x00005572b3a3eec1 mm_device_create_modem (/nix/store/cpsfxjjh8ar85ka6znkjbjyzmvyf1fk4-modemmanager-1.24.0/bin/ModemManager + 0xafec1)
                                                 #11 0x00005572b3a0a86b device_support_check_ready (/nix/store/cpsfxjjh8ar85ka6znkjbjyzmvyf1fk4-modemmanager-1.24.0/bin/ModemManager + 0x7b86b)
                                                 #12 0x00007f4604ac9dcc g_task_return_now (libgio-2.0.so.0 + 0xc9dcc)
                                                 #13 0x00007f4604acac83 g_task_return (libgio-2.0.so.0 + 0xcac83)
                                                 #14 0x00005572b3a7e91d device_context_run_ready (/nix/store/cpsfxjjh8ar85ka6znkjbjyzmvyf1fk4-modemmanager-1.24.0/bin/ModemManager + 0xef91d)
                                                 #15 0x00007f4604ac9dcc g_task_return_now (libgio-2.0.so.0 + 0xc9dcc)
                                                 #16 0x00007f4604acac83 g_task_return (libgio-2.0.so.0 + 0xcac83)
                                                 #17 0x00005572b3a7d3f1 device_context_continue (/nix/store/cpsfxjjh8ar85ka6znkjbjyzmvyf1fk4-modemmanager-1.24.0/bin/ModemManager + 0xee3f1)
                                                 #18 0x00005572b3a7d552 device_context_min_probing_time_elapsed (/nix/store/cpsfxjjh8ar85ka6znkjbjyzmvyf1fk4-modemmanager-1.24.0/bin/ModemManager + 0xee552)
                                                 #19 0x00007f4604ccfec5 g_timeout_dispatch (libglib-2.0.so.0 + 0x66ec5)
                                                 #20 0x00007f4604ccb9ed g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x629ed)
                                                 #21 0x00007f4604ccee78 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65e78)
                                                 #22 0x00007f4604ccf967 g_main_loop_run (libglib-2.0.so.0 + 0x66967)
                                                 #23 0x00005572b39ff197 main (/nix/store/cpsfxjjh8ar85ka6znkjbjyzmvyf1fk4-modemmanager-1.24.0/bin/ModemManager + 0x70197)
                                                 #24 0x00007f4603e2a4d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
                                                 #25 0x00007f4603e2a59b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
                                                 #26 0x00005572b39ff3c5 _start (/nix/store/cpsfxjjh8ar85ka6znkjbjyzmvyf1fk4-modemmanager-1.24.0/bin/ModemManager + 0x703c5)

                                                 Stack trace of thread 4028:
                                                 #0  0x00007f4603f208bd syscall (libc.so.6 + 0x1208bd)
                                                 #1  0x00007f4604d02129 g_cond_wait (libglib-2.0.so.0 + 0x99129)
                                                 #2  0x00007f4604c92cab g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29cab)
                                                 #3  0x00007f4604d02b8f g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x99b8f)
                                                 #4  0x00007f4604d0289d g_thread_proxy (libglib-2.0.so.0 + 0x9989d)
                                                 #5  0x00007f4603e9a97a start_thread (libc.so.6 + 0x9a97a)
                                                 #6  0x00007f4603f22d2c __clone3 (libc.so.6 + 0x122d2c)

                                                 Stack trace of thread 4029:
                                                 #0  0x00007f4603f208bd syscall (libc.so.6 + 0x1208bd)
                                                 #1  0x00007f4604d02610 g_cond_wait_until (libglib-2.0.so.0 + 0x99610)
                                                 #2  0x00007f4604c92c6b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29c6b)
                                                 #3  0x00007f4604c93342 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a342)
                                                 #4  0x00007f4604d02f3f g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x99f3f)
                                                 #5  0x00007f4604d0289d g_thread_proxy (libglib-2.0.so.0 + 0x9989d)
                                                 #6  0x00007f4603e9a97a start_thread (libc.so.6 + 0x9a97a)
                                                 #7  0x00007f4603f22d2c __clone3 (libc.so.6 + 0x122d2c)

                                                 Stack trace of thread 4030:
                                                 #0  0x00007f4603f208bd syscall (libc.so.6 + 0x1208bd)
                                                 #1  0x00007f4604d02610 g_cond_wait_until (libglib-2.0.so.0 + 0x99610)
                                                 #2  0x00007f4604c92c6b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29c6b)
                                                 #3  0x00007f4604c93342 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a342)
                                                 #4  0x00007f4604d02f3f g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x99f3f)
                                                 #5  0x00007f4604d0289d g_thread_proxy (libglib-2.0.so.0 + 0x9989d)
                                                 #6  0x00007f4603e9a97a start_thread (libc.so.6 + 0x9a97a)
                                                 #7  0x00007f4603f22d2c __clone3 (libc.so.6 + 0x122d2c)

                                                 Stack trace of thread 4031:
                                                 #0  0x00007f4603f14a10 ppoll (libc.so.6 + 0x114a10)
                                                 #1  0x00007f4604ccef68 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65f68)
                                                 #2  0x00007f4604ccf967 g_main_loop_run (libglib-2.0.so.0 + 0x66967)
                                                 #3  0x00007f4604b4180e gdbus_shared_thread_func (libgio-2.0.so.0 + 0x14180e)
                                                 #4  0x00007f4604d0289d g_thread_proxy (libglib-2.0.so.0 + 0x9989d)
                                                 #5  0x00007f4603e9a97a start_thread (libc.so.6 + 0x9a97a)
                                                 #6  0x00007f4603f22d2c __clone3 (libc.so.6 + 0x122d2c)

                                                 Stack trace of thread 4027:
                                                 #0  0x00007f4603f14a10 ppoll (libc.so.6 + 0x114a10)
                                                 #1  0x00007f4604ccef68 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65f68)
                                                 #2  0x00007f4604ccf70f g_main_context_iteration (libglib-2.0.so.0 + 0x6670f)
                                                 #3  0x00007f4604ccf761 glib_worker_main (libglib-2.0.so.0 + 0x66761)
                                                 #4  0x00007f4604d0289d g_thread_proxy (libglib-2.0.so.0 + 0x9989d)
                                                 #5  0x00007f4603e9a97a start_thread (libc.so.6 + 0x9a97a)
                                                 #6  0x00007f4603f22d2c __clone3 (libc.so.6 + 0x122d2c)
                                                 ELF object binary architecture: AMD x86-64
Dec 09 15:17:39 firebrat systemd[1]: ModemManager.service: Main process exited, code=dumped, status=6/ABRT
Dec 09 15:17:39 firebrat systemd[1]: ModemManager.service: Failed with result 'core-dump'.
Dec 09 15:17:39 firebrat systemd[1]: ModemManager.service: Scheduled restart job, restart counter is at 38.
Dec 09 15:17:39 firebrat systemd[1]: Starting Modem Manager...
Dec 09 15:17:39 firebrat ModemManager[4102]: <msg> ModemManager (version 1.24.0) starting in system bus...
Dec 09 15:17:39 firebrat systemd[1]: Started Modem Manager.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 25.11 (Xantusia), 25.11.20251204.c97c47f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/store/hv1dx0bah4m1mw2asfrg29wl17by9ngd-source`

### Notify maintainers

@jtojnar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/469173
