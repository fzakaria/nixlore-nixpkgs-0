From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS crashed when going to sleep
Date: Mon, 08 Dec 2025 12:06:22 +0000
Message-ID: <468957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468957
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I recently upgraded to 25.11, I got a very strange thing: when turning my laptop into sleep mode (closed lid), it started to run at 100%CPU and overheated in its wallet, smelling burn when finding it 30mn later.

Here are the logs:
```
déc. 08 12:06:14 bestosprec systemd-logind[2180]: Lid closed.
déc. 08 12:06:14 bestosprec dbus-daemon[2106]: [system] Activating service name='org.kde.powerdevil.wakeupsourcehelper' requested by ':1.60' (uid=1000 pid=5390 comm="/nix/store/2jy381lk4gvjh7321ddxfkvl0wy9n9vr-powerd") (using servicehelper)
déc. 08 12:06:14 bestosprec org.kde.powerdevil.wakeupsourcehelper[49299]: Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
                                                                           Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
                                                                           If this causes problems, reconfigure your locale. See the locale(1) manual
                                                                           for more information.
déc. 08 12:06:14 bestosprec dbus-daemon[2106]: [system] Successfully activated service 'org.kde.powerdevil.wakeupsourcehelper'
déc. 08 12:06:14 bestosprec systemd-logind[2180]: The system will suspend now!
déc. 08 12:06:14 bestosprec ModemManager[5664]: <msg> [sleep-monitor-systemd] system is about to suspend
déc. 08 12:06:14 bestosprec dbus-daemon[2106]: [system] Rejected send message, 2 matched rules; type="method_call", sender=":1.52" (uid=1000 pid=5215 comm="/nix/store/2jqiby8izmi0lwwjy3yck96ywhlbc4qd-kwin-6") interface="org.freedesktop.login1.>
déc. 08 12:06:14 bestosprec dbus-daemon[2106]: [system] Activating via systemd: service name='org.freedesktop.nm_dispatcher' unit='dbus-org.freedesktop.nm-dispatcher.service' requested by ':1.8' (uid=0 pid=2268 comm="/nix/store/h91szsp5bk28zdd>
déc. 08 12:06:14 bestosprec kwin_wayland[5215]: Failed to delay sleep: Rejected send message, 2 matched rules; type="method_call", sender=":1.52" (uid=1000 pid=5215 comm="/nix/store/2jqiby8izmi0lwwjy3yck96ywhlbc4qd-kwin-6") interface="org.free>
déc. 08 12:06:14 bestosprec systemd[1]: Starting Network Manager Script Dispatcher Service...
déc. 08 12:06:14 bestosprec dbus-daemon[2106]: [system] Successfully activated service 'org.freedesktop.nm_dispatcher'
déc. 08 12:06:14 bestosprec systemd[1]: Started Network Manager Script Dispatcher Service.
déc. 08 12:06:14 bestosprec kernel: wlp0s20f3: deauthenticating from 10:a8:29:ce:5b:af by local choice (Reason: 3=DEAUTH_LEAVING)
déc. 08 12:06:14 bestosprec wpa_supplicant[2448]: nl80211: send_event_marker failed: Source based routing not supported
déc. 08 12:06:14 bestosprec wpa_supplicant[2448]: wlp0s20f3: CTRL-EVENT-DISCONNECTED bssid=10:a8:29:ce:5b:af reason=3 locally_generated=1
déc. 08 12:06:14 bestosprec wpa_supplicant[2448]: wlp0s20f3: CTRL-EVENT-DSCP-POLICY clear_all
déc. 08 12:06:14 bestosprec avahi-daemon[2102]: Withdrawing address record for fe80::91c5:4194:c2f5:b98b on wlp0s20f3.
déc. 08 12:06:14 bestosprec avahi-daemon[2102]: Leaving mDNS multicast group on interface wlp0s20f3.IPv6 with address fe80::91c5:4194:c2f5:b98b.
déc. 08 12:06:14 bestosprec avahi-daemon[2102]: Interface wlp0s20f3.IPv6 no longer relevant for mDNS.
déc. 08 12:06:14 bestosprec wpa_supplicant[2448]: wlp0s20f3: PMKSA-CACHE-REMOVED 10:a8:29:ce:5b:af 0
déc. 08 12:06:14 bestosprec avahi-daemon[2102]: Interface wlp0s20f3.IPv4 no longer relevant for mDNS.
déc. 08 12:06:14 bestosprec wpa_supplicant[2448]: wlp0s20f3: PMKSA-CACHE-REMOVED 38:91:b7:14:ac:2f 0
déc. 08 12:06:14 bestosprec wpa_supplicant[2448]: wlp0s20f3: PMKSA-CACHE-REMOVED 10:a8:29:ce:5b:a0 0
déc. 08 12:06:14 bestosprec wpa_supplicant[2448]: wlp0s20f3: PMKSA-CACHE-REMOVED 38:91:b7:14:ac:20 0
déc. 08 12:06:14 bestosprec wpa_supplicant[2448]: wlp0s20f3: PMKSA-CACHE-REMOVED 10:a8:29:ce:e4:2f 0
déc. 08 12:06:14 bestosprec wpa_supplicant[2448]: wlp0s20f3: PMKSA-CACHE-REMOVED 10:a8:29:ce:e4:20 0
déc. 08 12:06:14 bestosprec wpa_supplicant[2448]: wlp0s20f3: PMKSA-CACHE-REMOVED 10:a8:29:ce:1d:e0 0
déc. 08 12:06:14 bestosprec wpa_supplicant[2448]: wlp0s20f3: PMKSA-CACHE-REMOVED 38:91:b7:14:a0:00 0
déc. 08 12:06:14 bestosprec wpa_supplicant[2448]: wlp0s20f3: PMKSA-CACHE-REMOVED 38:91:b7:13:4a:0f 0
déc. 08 12:06:14 bestosprec wpa_supplicant[2448]: wlp0s20f3: PMKSA-CACHE-REMOVED 10:a8:29:ce:1d:ef 0
déc. 08 12:06:14 bestosprec wpa_supplicant[2448]: wlp0s20f3: PMKSA-CACHE-REMOVED 38:91:b7:13:4a:00 0
déc. 08 12:06:14 bestosprec avahi-daemon[2102]: Leaving mDNS multicast group on interface wlp0s20f3.IPv4 with address 10.3.71.71.
déc. 08 12:06:14 bestosprec avahi-daemon[2102]: Withdrawing address record for 10.3.71.71 on wlp0s20f3.
déc. 08 12:06:14 bestosprec avahi-daemon[2102]: Joining mDNS multicast group on interface wlp0s20f3.IPv4 with address 10.3.71.71.
déc. 08 12:06:14 bestosprec avahi-daemon[2102]: New relevant interface wlp0s20f3.IPv4 for mDNS.
déc. 08 12:06:14 bestosprec avahi-daemon[2102]: Registering new address record for 10.3.71.71 on wlp0s20f3.IPv4.
déc. 08 12:06:14 bestosprec avahi-daemon[2102]: Withdrawing address record for 10.3.71.71 on wlp0s20f3.
déc. 08 12:06:14 bestosprec avahi-daemon[2102]: Leaving mDNS multicast group on interface wlp0s20f3.IPv4 with address 10.3.71.71.
déc. 08 12:06:14 bestosprec avahi-daemon[2102]: Interface wlp0s20f3.IPv4 no longer relevant for mDNS.
déc. 08 12:06:14 bestosprec systemd[1]: Stopped target Host and Network Name Lookups.
déc. 08 12:06:14 bestosprec systemd[1]: Stopping Host and Network Name Lookups...
déc. 08 12:06:14 bestosprec systemd[1]: Stopped target User and Group Name Lookups.
déc. 08 12:06:14 bestosprec systemd[1]: Stopping User and Group Name Lookups...
déc. 08 12:06:14 bestosprec systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
déc. 08 12:06:14 bestosprec systemd[1]: nscd.service: Deactivated successfully.
déc. 08 12:06:14 bestosprec systemd[1]: Stopped Name Service Cache Daemon (nsncd).
déc. 08 12:06:14 bestosprec systemd[1]: nscd.service: Consumed 492ms CPU time, 5M memory peak, 44K read from disk, 113.1K incoming IP traffic, 64.3K outgoing IP traffic.
déc. 08 12:06:14 bestosprec avahi-daemon[2102]: Got SIGHUP, reloading.
déc. 08 12:06:14 bestosprec systemd[1]: Starting Name Service Cache Daemon (nsncd)...
déc. 08 12:06:14 bestosprec avahi-daemon[2102]: No service file found in /etc/avahi/services.
déc. 08 12:06:14 bestosprec systemd[1]: Stopping Network Time Synchronization...
déc. 08 12:06:14 bestosprec nsncd[49368]: Dec 08 11:06:14.928 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
déc. 08 12:06:14 bestosprec systemd[1]: Started Name Service Cache Daemon (nsncd).
déc. 08 12:06:14 bestosprec systemd[1]: Reached target Host and Network Name Lookups.
déc. 08 12:06:14 bestosprec systemd[1]: Reached target User and Group Name Lookups.
déc. 08 12:06:14 bestosprec systemd[1]: systemd-timesyncd.service: Deactivated successfully.
déc. 08 12:06:14 bestosprec systemd[1]: Stopped Network Time Synchronization.
déc. 08 12:06:14 bestosprec systemd[1]: systemd-timesyncd.service: Consumed 72ms CPU time, 3.2M memory peak, 12K read from disk, 912B incoming IP traffic, 988B outgoing IP traffic.
déc. 08 12:06:14 bestosprec systemd[1]: Starting Network Time Synchronization...
déc. 08 12:06:15 bestosprec systemd-timesyncd[49394]: Disabling NSCD because DNSSEC validation is turned off
déc. 08 12:06:15 bestosprec systemd[1]: Started Network Time Synchronization.
déc. 08 12:06:15 bestosprec nm-dispatcher[49379]: Done!
déc. 08 12:06:15 bestosprec wpa_supplicant[2448]: p2p-dev-wlp0s20: CTRL-EVENT-DSCP-POLICY clear_all
déc. 08 12:06:15 bestosprec wpa_supplicant[2448]: p2p-dev-wlp0s20: CTRL-EVENT-DSCP-POLICY clear_all
déc. 08 12:06:15 bestosprec wpa_supplicant[2448]: nl80211: deinit ifname=p2p-dev-wlp0s20 disabled_11b_rates=0
déc. 08 12:06:15 bestosprec wpa_supplicant[2448]: wlp0s20f3: CTRL-EVENT-DSCP-POLICY clear_all
déc. 08 12:06:15 bestosprec wpa_supplicant[2448]: wlp0s20f3: CTRL-EVENT-DSCP-POLICY clear_all
déc. 08 12:06:15 bestosprec wpa_supplicant[2448]: nl80211: deinit ifname=wlp0s20f3 disabled_11b_rates=0
déc. 08 12:06:15 bestosprec systemd[1]: Starting Pre-Sleep Actions...
déc. 08 12:06:15 bestosprec kscreenlocker_greet[49309]: The backend got an unknown wallpaper provider type. The wallpaper will now fall back to the default. Please check your wallpaper configuration!
déc. 08 12:06:15 bestosprec systemd[1]: pre-sleep.service: Deactivated successfully.
déc. 08 12:06:15 bestosprec systemd[1]: Finished Pre-Sleep Actions.
déc. 08 12:06:15 bestosprec systemd[1]: Reached target Sleep.
déc. 08 12:06:15 bestosprec systemd[1]: Starting System Suspend...
déc. 08 12:06:15 bestosprec systemd[1]: user-175.slice: Unit now frozen-by-parent.
déc. 08 12:06:15 bestosprec systemd[1]: session-2.scope: Unit now frozen-by-parent.
déc. 08 12:06:15 bestosprec systemd[1]: user.slice: Unit now frozen.
déc. 08 12:06:15 bestosprec systemd[1]: user-1000.slice: Unit now frozen-by-parent.
déc. 08 12:06:15 bestosprec systemd[1]: user@1000.service: Unit now frozen-by-parent.
déc. 08 12:06:15 bestosprec systemd-sleep[49413]: Successfully froze unit 'user.slice'.
déc. 08 12:06:15 bestosprec systemd-sleep[49413]: Performing sleep operation 'suspend'...
déc. 08 12:06:15 bestosprec kernel: PM: suspend entry (s2idle)
déc. 08 12:06:15 bestosprec kernel: Filesystems sync: 0.008 seconds
déc. 08 12:06:16 bestosprec usbmuxd[2137]: libusb: error [udev_hotplug_event] ignoring udev action change
déc. 08 12:07:18 bestosprec kernel: Freezing user space processes
déc. 08 12:07:18 bestosprec kernel: Freezing user space processes completed (elapsed 0.003 seconds)
déc. 08 12:07:18 bestosprec rtkit-daemon[2658]: The canary thread is apparently starving. Taking action.
déc. 08 12:07:18 bestosprec zed[32607]: Exiting
déc. 08 12:07:18 bestosprec kernel: OOM killer disabled.
déc. 08 12:07:18 bestosprec rtkit-daemon[2658]: Demoting known real-time threads.
déc. 08 12:07:18 bestosprec (udev-worker)[49440]: video2: Spawned process 'v4l_id /dev/video2' [49462] is taking longer than 59s to complete.
déc. 08 12:07:18 bestosprec kernel: Freezing remaining freezable tasks
déc. 08 12:07:18 bestosprec rtkit-daemon[2658]: Successfully demoted thread 42025 of process 41787.
déc. 08 12:07:18 bestosprec (udev-worker)[49436]: video0: Spawned process 'v4l_id /dev/video0' [49460] is taking longer than 59s to complete.
déc. 08 12:07:18 bestosprec kernel: Freezing remaining freezable tasks completed (elapsed 0.001 seconds)
déc. 08 12:07:18 bestosprec rtkit-daemon[2658]: Successfully demoted thread 41985 of process 41787.
déc. 08 12:07:18 bestosprec systemd-udevd[1276]: video0: Worker [49436] processing SEQNUM=6503 is taking a long time.
déc. 08 12:07:18 bestosprec kernel: printk: Suspending console(s) (use no_console_suspend to debug)
déc. 08 12:07:18 bestosprec rtkit-daemon[2658]: Successfully demoted thread 28638 of process 28260.
déc. 08 12:07:18 bestosprec systemd-udevd[1276]: video2: Worker [49440] processing SEQNUM=6506 is taking a long time.
déc. 08 12:07:18 bestosprec kernel: e1000e: EEE TX LPI TIMER: 00000011
déc. 08 12:07:18 bestosprec rtkit-daemon[2658]: Successfully demoted thread 27698 of process 26138.
déc. 08 12:07:18 bestosprec kernel: NVRM: nvCheckOkFailedNoLog: Check failed: Out of memory [NV_ERR_NO_MEMORY] (0x00000051) returned from _memdescAllocInternal(pMemDesc) @ mem_desc.c:1353
déc. 08 12:07:18 bestosprec rtkit-daemon[2658]: Successfully demoted thread 8024 of process 6086.
déc. 08 12:07:18 bestosprec kernel: NVRM: nvAssertFailedNoLog: Assertion failed: status == NV_OK @ fbsr_gm107.c:385
déc. 08 12:07:18 bestosprec rtkit-daemon[2658]: Successfully demoted thread 6236 of process 6086.
déc. 08 12:07:18 bestosprec kernel: kworker/u89:10: vmalloc error: size 12570624, failed to allocate pages, mode:0xcc2(GFP_KERNEL|__GFP_HIGHMEM), nodemask=(null),cpuset=/,mems_allowed=0
déc. 08 12:07:18 bestosprec rtkit-daemon[2658]: Successfully demoted thread 5548 of process 5532.
déc. 08 12:07:18 bestosprec kernel: CPU: 5 UID: 0 PID: 43808 Comm: kworker/u89:10 Tainted: P           O       6.12.60 #1-NixOS
déc. 08 12:07:18 bestosprec rtkit-daemon[2658]: Successfully demoted thread 5532 of process 5532.
déc. 08 12:07:18 bestosprec kernel: Tainted: [P]=PROPRIETARY_MODULE, [O]=OOT_MODULE
déc. 08 12:07:18 bestosprec rtkit-daemon[2658]: Successfully demoted thread 5316 of process 5267.
déc. 08 12:07:18 bestosprec kernel: Hardware name: Dell Inc. Precision 3591/0KTW71, BIOS 1.13.0 02/07/2025
déc. 08 12:07:18 bestosprec rtkit-daemon[2658]: Successfully demoted thread 5267 of process 5267.
déc. 08 12:07:18 bestosprec kernel: Workqueue: async async_run_entry_fn
déc. 08 12:07:18 bestosprec rtkit-daemon[2658]: Successfully demoted thread 5270 of process 5266.
déc. 08 12:07:18 bestosprec kernel: Call Trace:
déc. 08 12:07:18 bestosprec rtkit-daemon[2658]: Successfully demoted thread 5266 of process 5266.
déc. 08 12:07:18 bestosprec kernel:  <TASK>
déc. 08 12:07:18 bestosprec rtkit-daemon[2658]: Demoted 12 threads.
déc. 08 12:07:18 bestosprec kernel:  dump_stack_lvl+0x5d/0x80
déc. 08 12:07:18 bestosprec kernel:  warn_alloc+0x164/0x190
déc. 08 12:07:18 bestosprec kernel:  __vmalloc_node_range_noprof+0x78c/0x810
déc. 08 12:07:18 bestosprec systemd[1]: zfs-zed.service: Deactivated successfully.
déc. 08 12:07:18 bestosprec kernel:  ? os_alloc_mem+0xb3/0x140 [nvidia]
déc. 08 12:07:18 bestosprec kernel:  __vmalloc_node_noprof+0x4e/0x70
déc. 08 12:07:18 bestosprec kernel:  ? os_alloc_mem+0xb3/0x140 [nvidia]
déc. 08 12:07:18 bestosprec kernel:  os_alloc_mem+0xb3/0x140 [nvidia]
déc. 08 12:07:18 bestosprec kernel:  _portMemAllocNonPagedUntracked+0x25/0x50 [nvidia]
déc. 08 12:07:18 bestosprec kernel:  _portMemAllocatorAlloc+0x32/0x170 [nvidia]
déc. 08 12:07:18 bestosprec kernel:  fbsrCopyMemoryMemDesc_GM107+0x7f/0xe00 [nvidia]
déc. 08 12:07:18 bestosprec kernel:  ? __vunmap_range_noflush+0x4d9/0x560
déc. 08 12:07:18 bestosprec kernel:  ? free_unref_page_commit+0x7c/0x340
déc. 08 12:07:18 bestosprec kernel:  ? vfree.part.0+0xf1/0x290
déc. 08 12:07:18 bestosprec kernel:  _memmgrWalkHeap+0x3f/0x4d0 [nvidia]
déc. 08 12:07:18 bestosprec kernel:  ? fbsrBegin_GM107+0x6e9/0x9b0 [nvidia]
déc. 08 12:07:18 bestosprec kernel:  memmgrSavePowerMgmtState_KERNEL+0x14a/0x370 [nvidia]
déc. 08 12:07:18 bestosprec kernel:  ? ktime_get_raw_ts64+0x34/0xf0
déc. 08 12:07:18 bestosprec kernel:  kmemsysStateUnload_IMPL+0x4a/0x90 [nvidia]
déc. 08 12:07:18 bestosprec kernel:  gpuStateUnload_IMPL+0x299/0x830 [nvidia]
déc. 08 12:07:18 bestosprec kernel:  gpuPowerManagementEnter.isra.0+0x89/0x1a0 [nvidia]
déc. 08 12:07:18 bestosprec kernel:  gpuEnterStandby_IMPL+0xc2/0x310 [nvidia]
déc. 08 12:07:18 bestosprec kernel:  ? up+0x56/0xa0
déc. 08 12:07:18 bestosprec kernel:  RmPowerManagement+0x113/0x198 [nvidia]
déc. 08 12:07:18 bestosprec kernel:  ? rmGpuLocksAcquire+0xe5/0x160 [nvidia]
déc. 08 12:07:18 bestosprec kernel:  rm_power_management+0x11e/0x2d0 [nvidia]
déc. 08 12:07:18 bestosprec kernel:  ? wait_for_completion+0x95/0x160
déc. 08 12:07:18 bestosprec kernel:  nv_power_management+0x96/0x190 [nvidia]
déc. 08 12:07:18 bestosprec kernel:  nvidia_suspend+0x6f/0xf0 [nvidia]
déc. 08 12:07:18 bestosprec kernel:  nv_pmops_suspend+0x19/0x50 [nvidia]
déc. 08 12:07:18 bestosprec kernel:  pci_pm_suspend+0x74/0x160
déc. 08 12:07:18 bestosprec kernel:  ? __pfx_pci_pm_suspend+0x10/0x10
déc. 08 12:07:18 bestosprec kernel:  dpm_run_callback+0x47/0x150
déc. 08 12:07:18 bestosprec kernel:  device_suspend+0x141/0x520
déc. 08 12:07:18 bestosprec kernel:  ? try_to_wake_up+0x2fb/0x700
déc. 08 12:07:18 bestosprec kernel:  async_suspend+0x1d/0x30
déc. 08 12:07:18 bestosprec kernel:  async_run_entry_fn+0x31/0x130
déc. 08 12:07:18 bestosprec kernel:  process_one_work+0x18a/0x350
déc. 08 12:07:18 bestosprec kernel:  worker_thread+0x220/0x350
déc. 08 12:07:18 bestosprec kernel:  ? __pfx_worker_thread+0x10/0x10
déc. 08 12:07:18 bestosprec kernel:  ? __pfx_worker_thread+0x10/0x10
déc. 08 12:07:18 bestosprec kernel:  kthread+0xcd/0x100
déc. 08 12:07:18 bestosprec kernel:  ? __pfx_kthread+0x10/0x10
déc. 08 12:07:18 bestosprec kernel:  ret_from_fork+0x31/0x50
déc. 08 12:07:18 bestosprec kernel:  ? __pfx_kthread+0x10/0x10
déc. 08 12:07:18 bestosprec kernel:  ret_from_fork_asm+0x1a/0x30
déc. 08 12:07:18 bestosprec kernel:  </TASK>
déc. 08 12:07:18 bestosprec kernel: Mem-Info:
déc. 08 12:07:18 bestosprec kernel: active_anon:1282254 inactive_anon:627074 isolated_anon:0
                                      active_file:179267 inactive_file:226195 isolated_file:0
                                      unevictable:265037 dirty:33 writeback:19
                                      slab_reclaimable:1215970 slab_unreclaimable:2194007
                                      mapped:260124 shmem:462210 pagetables:30612
                                      sec_pagetables:582 bounce:0
                                      kernel_misc_reclaimable:0
                                      free:81050 free_pcp:1154 free_cma:0
déc. 08 12:07:18 bestosprec kernel: Node 0 active_anon:5129016kB inactive_anon:2508296kB active_file:717068kB inactive_file:904780kB unevictable:1060148kB isolated(anon):0kB isolated(file):0kB mapped:1040496kB dirty:132kB writeback:76kB shmem:>
déc. 08 12:07:18 bestosprec kernel: Node 0 DMA free:11264kB boost:0kB min:32kB low:44kB high:56kB reserved_highatomic:0KB active_anon:0kB inactive_anon:0kB active_file:0kB inactive_file:0kB unevictable:0kB writepending:0kB present:15992kB mana>
déc. 08 12:07:18 bestosprec kernel: lowmem_reserve[]: 0 1122 31487 31487 31487
déc. 08 12:07:18 bestosprec kernel: Node 0 DMA32 free:123428kB boost:0kB min:2408kB low:3556kB high:4704kB reserved_highatomic:0KB active_anon:196972kB inactive_anon:87772kB active_file:26564kB inactive_file:31948kB unevictable:51972kB writepe>
déc. 08 12:07:18 bestosprec kernel: lowmem_reserve[]: 0 0 30364 30364 30364
déc. 08 12:07:18 bestosprec kernel: Node 0 Normal free:189508kB boost:135168kB min:200308kB low:231400kB high:262492kB reserved_highatomic:0KB active_anon:4932024kB inactive_anon:2420268kB active_file:690504kB inactive_file:872832kB unevictabl>
déc. 08 12:07:18 bestosprec kernel: lowmem_reserve[]: 0 0 0 0 0
déc. 08 12:07:18 bestosprec kernel: Node 0 DMA: 0*4kB 0*8kB 0*16kB 0*32kB 0*64kB 0*128kB 0*256kB 0*512kB 1*1024kB (U) 1*2048kB (M) 2*4096kB (M) = 11264kB
déc. 08 12:07:18 bestosprec kernel: Node 0 DMA32: 85*4kB (UME) 368*8kB (UME) 1041*16kB (UME) 1064*32kB (UME) 797*64kB (U) 132*128kB (U) 6*256kB (U) 0*512kB 0*1024kB 0*2048kB 0*4096kB = 123428kB
déc. 08 12:07:18 bestosprec kernel: Node 0 Normal: 1*4kB (E) 3683*8kB (ME) 5014*16kB (ME) 1272*32kB (ME) 612*64kB (E) 0*128kB 0*256kB 0*512kB 0*1024kB 0*2048kB 0*4096kB = 189564kB
déc. 08 12:07:18 bestosprec kernel: Node 0 hugepages_total=0 hugepages_free=0 hugepages_surp=0 hugepages_size=1048576kB
déc. 08 12:07:18 bestosprec kernel: Node 0 hugepages_total=0 hugepages_free=0 hugepages_surp=0 hugepages_size=2048kB
déc. 08 12:07:18 bestosprec kernel: 983025 total pagecache pages
déc. 08 12:07:18 bestosprec kernel: 344680 pages in swap cache
déc. 08 12:07:18 bestosprec kernel: Free swap  = 29022916kB
déc. 08 12:07:18 bestosprec kernel: Total swap = 33791996kB
déc. 08 12:07:18 bestosprec kernel: 8246452 pages RAM
déc. 08 12:07:18 bestosprec kernel: 0 pages HighMem/MovableOnly
déc. 08 12:07:18 bestosprec kernel: 171286 pages reserved
déc. 08 12:07:18 bestosprec kernel: 0 pages cma reserved
déc. 08 12:07:18 bestosprec kernel: 0 pages hwpoisoned
déc. 08 12:07:18 bestosprec kernel: Memory allocations:
déc. 08 12:07:18 bestosprec kernel:     12.4 GiB   655535 mm/slub.c:2463 func:alloc_slab_page
déc. 08 12:07:18 bestosprec kernel:     6.84 GiB  7860490 /build/source/module/os/linux/spl/spl-kmem-cache.c:1224 [spl] func:spl_kmem_cache_alloc
déc. 08 12:07:18 bestosprec kernel:     5.75 GiB   376848 /build/source/module/os/linux/zfs/abd_os.c:298 [zfs] func:abd_alloc_chunks
déc. 08 12:07:18 bestosprec kernel:     5.42 GiB  1420491 mm/memory.c:1063 func:folio_prealloc
déc. 08 12:07:18 bestosprec kernel:     2.16 GiB  1868206 /build/source/module/os/linux/spl/spl-kmem.c:185 [spl] func:spl_kvmalloc
déc. 08 12:07:18 bestosprec kernel:     1.91 GiB   501966 mm/swap_state.c:477 func:__read_swap_cache_async
déc. 08 12:07:18 bestosprec kernel:     1.75 GiB        0 mm/compaction.c:1881 func:compaction_alloc
déc. 08 12:07:18 bestosprec kernel:     1.49 GiB   379572 mm/shmem.c:1773 func:shmem_alloc_folio
déc. 08 12:07:18 bestosprec kernel:      729 MiB   186915 /build/source/module/os/linux/spl/spl-kmem-cache.c:147 [spl] func:kv_alloc
déc. 08 12:07:18 bestosprec kernel:      685 MiB   175472 mm/filemap.c:1953 func:__filemap_get_folio
déc. 08 12:07:18 bestosprec kernel: NVRM: nvAssertFailedNoLog: Assertion failed: 0 @ fbsr_gm107.c:803
déc. 08 12:07:18 bestosprec kernel: NVRM: nvAssertFailedNoLog: Assertion failed: pMemoryManager->pCeUtils == NULL @ mem_mgr.c:3975
déc. 08 12:07:18 bestosprec kernel: NVRM: nvAssertOkFailedNoLog: Assertion failed: Generic Error: Invalid state [NV_ERR_INVALID_STATE] (0x00000040) returned from memmgrInitCeUtils(pMemoryManager, NV_FALSE) @ fbsr_gm107.c:311
déc. 08 12:07:18 bestosprec kernel: NVRM: nvAssertFailedNoLog: Assertion failed: pMemoryManager->pCeUtils == NULL @ mem_mgr.c:3975
déc. 08 12:07:18 bestosprec kernel: NVRM: nvAssertOkFailedNoLog: Assertion failed: Generic Error: Invalid state [NV_ERR_INVALID_STATE] (0x00000040) returned from memmgrInitCeUtils(pMemoryManager, NV_FALSE) @ fbsr_gm107.c:311
déc. 08 12:07:18 bestosprec kernel: NVRM: nvAssertFailedNoLog: Assertion failed: listCount(&pKernelBus->virtualBar2[gfid].usedMapList) == 0 @ kern_bus_vbar2.c:346
déc. 08 12:07:18 bestosprec kernel: NVRM: kgspHealthCheck_TU102: ****************************** GSP-CrashCat Report *******************************
déc. 08 12:07:18 bestosprec kernel: NVRM: Xid (PCI:0000:01:00): 120, GSP task exception: load access page fault (cause:0xd) @ pc:0x133f4c2, partition:2#0, task:3
déc. 08 12:07:18 bestosprec kernel: NVRM:     Reported by libos partition:2#4 kernel v3.1 [0] @ ts:5034
déc. 08 12:07:18 bestosprec kernel: NVRM:     RISC-V CSR State:
déc. 08 12:07:18 bestosprec kernel: NVRM:         sstatus:0x0000000200000020  sscratch:0xffffffffa30124d0     sie:0x0000000000000220  sip:0x0000000000000000
déc. 08 12:07:18 bestosprec kernel: NVRM:         sepc:0x000000000133f4c2     stval:0x0000000000000080  scause:0x000000000000000d
déc. 08 12:07:18 bestosprec kernel: NVRM:     RISC-V GPR State:
déc. 08 12:07:18 bestosprec kernel: NVRM:         ra:0x000000000133f5ca   sp:0x0000000400a0a9a0   gp:0x0000000000000000   tp:0x0000000000000000
déc. 08 12:07:18 bestosprec kernel: NVRM:         a0:0x0000000000000000   a1:0x00000003fa020530   a2:0x0000000000000004   a3:0x0000000000000040
déc. 08 12:07:18 bestosprec kernel: NVRM:         a4:0x0000000000000000   a5:0x0000000000000100   a6:0x0000000000001010   a7:0x0000000000000004
déc. 08 12:07:18 bestosprec kernel: NVRM:         s0:0x0000000400a0aa20   s1:0x0000000004bdc110   s2:0x0000000400a0aa60   s3:0x0000000400a0aa40
déc. 08 12:07:18 bestosprec kernel: NVRM:         s4:0x00000003fa1e1350   s5:0x00000000040b6b10   s6:0x00000003fa1c3790   s7:0x00000003fa1e5fb0
déc. 08 12:07:18 bestosprec kernel: NVRM:         s8:0x00000003fa2eba50   s9:0x00000000040b6b10  s10:0x0000000000000000  s11:0x000000000009d800
déc. 08 12:07:18 bestosprec kernel: NVRM:         t0:0x0000000000000020   t1:0x0000000000000001   t2:0x0000000000000000   t3:0x0000000000000020
déc. 08 12:07:18 bestosprec kernel: NVRM:         t4:0x0000000000000000   t5:0x0000000400a0a7b1   t6:0x0000000000000020
déc. 08 12:07:18 bestosprec kernel: NVRM:     Stack Trace:
déc. 08 12:07:18 bestosprec kernel: NVRM:         0x000000000133f4c2
déc. 08 12:07:18 bestosprec kernel: NVRM:         0x0000000001348c52
déc. 08 12:07:18 bestosprec kernel: NVRM:         0x00000000013515b0
déc. 08 12:07:18 bestosprec kernel: NVRM:         0x00000000012f86c0
déc. 08 12:07:18 bestosprec kernel: NVRM:         0x00000000013f45ce
déc. 08 12:07:18 bestosprec kernel: NVRM:         0x00000000019cdd12
déc. 08 12:07:18 bestosprec kernel: NVRM:         0x00000000019d7d1c
déc. 08 12:07:18 bestosprec kernel: NVRM:         0x0000000001ad6650
déc. 08 12:07:18 bestosprec kernel: NVRM:         0x00000000019f9daa
déc. 08 12:07:18 bestosprec kernel: NVRM:         0x0000000001b34864
déc. 08 12:07:18 bestosprec kernel: NVRM:         0x00000000019e06a6
déc. 08 12:07:18 bestosprec kernel: NVRM:     PC Trace:
déc. 08 12:07:18 bestosprec kernel: NVRM:         0x000000000133f4c2  0xffffffff93009c54  0x000000000133f4ba  0xffffffff93009c54
déc. 08 12:07:18 bestosprec kernel: NVRM:     Local I/O Register State:
déc. 08 12:07:18 bestosprec kernel: NVRM:         0x01281500:0x00000000   0x01281504:0xbadf2028   0x01281508:0x0013ce00   0x01281510:0x00000000
déc. 08 12:07:18 bestosprec kernel: NVRM:         0x01281528:0x01040042   0x0128152c:0x01000040   0x01281530:0x00000000   0x01280008:0x00008040
déc. 08 12:07:18 bestosprec kernel: NVRM:     ------------[ end crash report ]------------
déc. 08 12:07:18 bestosprec kernel: NVRM: GPU0 GSP RPC buffer contains function 4128 (GSP_POST_NOCAT_RECORD) and data 0x0000000000000005 0x0000000001348c52.
déc. 08 12:07:18 bestosprec kernel: NVRM: GPU0 RPC history (CPU -> GSP):
déc. 08 12:07:18 bestosprec kernel: NVRM:     entry function                   data0              data1              ts_start           ts_end             duration actively_polling
déc. 08 12:07:18 bestosprec kernel: NVRM:      0    47   UNLOADING_GUEST_DRIVE 0x0000000000000000 0x0000000000000000 0x0006456ec8bd830c 0x0000000000000000          y
déc. 08 12:07:18 bestosprec kernel: NVRM:     -1    76   GSP_RM_CONTROL        0x0000000020800301 0x0000000000000014 0x0006456ec8bbf56d 0x0006456ec8bbf649    220us  
déc. 08 12:07:18 bestosprec kernel: NVRM:     -2    103  GSP_RM_ALLOC          0x000000000000007e 0x0000000000000018 0x0006456ec8bbf411 0x0006456ec8bbf566    341us  
déc. 08 12:07:18 bestosprec kernel: NVRM:     -3    76   GSP_RM_CONTROL        0x00000000a06f0103 0x0000000000000002 0x0006456ec8bbf1e9 0x0006456ec8bbf406    541us  
déc. 08 12:07:18 bestosprec kernel: NVRM:     -4    103  GSP_RM_ALLOC          0x000000000000c7b5 0x0000000000000008 0x0006456ec8bbeedd 0x0006456ec8bbf1df    770us  
déc. 08 12:07:18 bestosprec kernel: NVRM:     -5    103  GSP_RM_ALLOC          0x000000000000c56f 0x0000000000000170 0x0006456ec8ba1876 0x0006456ec8ba20b6   2112us  
déc. 08 12:07:18 bestosprec kernel: NVRM:     -6    76   GSP_RM_CONTROL        0x0000000020802a08 0x0000000000000004 0x0006456ec8ba16a2 0x0006456ec8ba1830    398us  
déc. 08 12:07:18 bestosprec kernel: NVRM:     -7    10   FREE                  0x000000000000000c 0x0000000000000000 0x0006456ec8ba14ca 0x0006456ec8ba15fe    308us  
déc. 08 12:07:18 bestosprec kernel: NVRM: GPU0 RPC event history (CPU <- GSP):
déc. 08 12:07:18 bestosprec kernel: NVRM:     entry function                   data0              data1              ts_start           ts_end             duration during_incomplete_rpc
déc. 08 12:07:18 bestosprec kernel: NVRM:      0    4128 GSP_POST_NOCAT_RECORD 0x0000000000000005 0x0000000001348c52 0x0006456ec8be50f6 0x0006456ec8be50f9      3us y
déc. 08 12:07:18 bestosprec kernel: NVRM:     -1    4108 UCODE_LIBOS_PRINT     0x0000000000000000 0x0000000000000000 0x0006456ec8be13b3 0x0006456ec8be13b5      2us y
déc. 08 12:07:18 bestosprec kernel: NVRM:     -2    4128 GSP_POST_NOCAT_RECORD 0x0000000000000005 0x00000000016fd214 0x0006456d9ccbbb8f 0x0006456d9ccbbb92      3us  
déc. 08 12:07:18 bestosprec kernel: NVRM:     -3    4108 UCODE_LIBOS_PRINT     0x0000000000000000 0x0000000000000000 0x0006456d9cc1530d 0x0006456d9cc1530d           
déc. 08 12:07:18 bestosprec kernel: NVRM:     -4    4108 UCODE_LIBOS_PRINT     0x0000000000000000 0x0000000000000000 0x0006456d9cc151c7 0x0006456d9cc151ca      3us  
déc. 08 12:07:18 bestosprec kernel: NVRM:     -5    4098 GSP_RUN_CPU_SEQUENCER 0x000000000000063a 0x0000000000003fe2 0x0006456d9cc0d123 0x0006456d9cc0e53b   5144us  
déc. 08 12:07:18 bestosprec kernel: NVRM:     -6    4108 UCODE_LIBOS_PRINT     0x0000000000000000 0x0000000000000000 0x0006456d176539e1 0x0006456d176539e4      3us  
déc. 08 12:07:18 bestosprec kernel: NVRM:     -7    4128 GSP_POST_NOCAT_RECORD 0x0000000000000005 0x00000000016fd214 0x0006456d172589ee 0x0006456d172589f2      4us  
déc. 08 12:07:18 bestosprec kernel: NVRM: kgspRcAndNotifyAllChannels_IMPL: RC all user channels for critical error 120.
déc. 08 12:07:18 bestosprec kernel: NVRM: kgspHealthCheck_TU102: **********************************************************************************
déc. 08 12:07:18 bestosprec kernel: NVRM: _issueRpcAndWait: rpcRecvPoll failed with status 0x00000062 for fn 4128!
déc. 08 12:07:18 bestosprec kernel: NVRM: _threadNodeCheckTimeout: _threadNodeCheckTimeout: currentTime: f52cff32a3f80 >= f52cff32a3f80
déc. 08 12:07:18 bestosprec kernel: NVRM: _threadNodeCheckTimeout: _threadNodeCheckTimeout: Timeout was set to: 30000 msecs!
déc. 08 12:07:18 bestosprec kernel: NVRM: gpuPowerManagementEnter: GSP unload failed at suspend (bootMode 0x1, newLevel 0x3): 0x62
déc. 08 12:07:18 bestosprec kernel: NVRM: nvAssertFailedNoLog: Assertion failed: pKernelPmu->pPrintBuf == NULL @ kern_pmu.c:186
déc. 08 12:07:18 bestosprec kernel: NVRM: gpuPowerManagementResume: cannot init libOS PMU logging structures: 0x40
déc. 08 12:07:18 bestosprec kernel: NVRM: subdeviceCtrlCmdPerfSetPowerstate_KERNEL: NV2080_CTRL_CMD_PERF_SET_POWERSTATE RPC failed
déc. 08 12:07:18 bestosprec kernel: NVRM: _kperfSendPostPowerStateCallback: Error getting Aux Power State:0x62
déc. 08 12:07:18 bestosprec kernel: nvidia 0000:01:00.0: PM: pci_pm_suspend(): nv_pmops_suspend [nvidia] returns -5
déc. 08 12:07:18 bestosprec kernel: nvidia 0000:01:00.0: PM: dpm_run_callback(): pci_pm_suspend returns -5
déc. 08 12:07:18 bestosprec kernel: nvidia 0000:01:00.0: PM: failed to suspend async: error -5
déc. 08 12:07:18 bestosprec kernel: PM: Some devices failed to suspend, or early wake event detected
déc. 08 12:07:18 bestosprec kernel: i915 0000:00:02.0: [drm] GT0: GuC firmware i915/mtl_guc_70.bin version 70.53.0
déc. 08 12:07:18 bestosprec kernel: i8042 kbd 00:03: activated
déc. 08 12:07:18 bestosprec kernel: i8042 aux 00:04: activated
déc. 08 12:07:18 bestosprec kernel: spd5118 0-0050: PM: dpm_run_callback(): spd5118_resume [spd5118] returns -6
déc. 08 12:07:18 bestosprec kernel: spd5118 0-0050: PM: failed to resume async: error -6
déc. 08 12:07:18 bestosprec kernel: i915 0000:00:02.0: [drm] GT0: GUC: submission enabled
déc. 08 12:07:18 bestosprec kernel: i915 0000:00:02.0: [drm] GT0: GUC: SLPC enabled
déc. 08 12:07:18 bestosprec kernel: i915 0000:00:02.0: [drm] GT0: GUC: RC enabled
déc. 08 12:07:18 bestosprec kernel: i915 0000:00:02.0: [drm] GT1: GuC firmware i915/mtl_guc_70.bin version 70.53.0
déc. 08 12:07:18 bestosprec kernel: i915 0000:00:02.0: [drm] GT1: HuC firmware i915/mtl_huc_gsc.bin version 8.5.4
déc. 08 12:07:18 bestosprec kernel: nvme nvme0: D3 entry latency set to 10 seconds
déc. 08 12:07:18 bestosprec kernel: nvme nvme0: 16/0/0 default/read/poll queues
déc. 08 12:07:18 bestosprec kernel: i915 0000:00:02.0: [drm] GT1: GUC: submission enabled
déc. 08 12:07:18 bestosprec kernel: i915 0000:00:02.0: [drm] GT1: GUC: SLPC enabled
déc. 08 12:07:18 bestosprec kernel: i915 0000:00:02.0: [drm] GT1: GUC: RC enabled
déc. 08 12:07:18 bestosprec kernel: iwlwifi 0000:00:14.3: Couldn't get the d3 notif -110
déc. 08 12:07:18 bestosprec kernel: iwlwifi 0000:00:14.3: Not valid error log pointer 0x0024B5C0 for RT uCode
déc. 08 12:07:18 bestosprec kernel: iwlwifi 0000:00:14.3: WFPM_UMAC_PD_NOTIFICATION: 0x1f
déc. 08 12:07:18 bestosprec kernel: iwlwifi 0000:00:14.3: WFPM_LMAC2_PD_NOTIFICATION: 0x1f
déc. 08 12:07:18 bestosprec kernel: iwlwifi 0000:00:14.3: WFPM_AUTH_KEY_0: 0x80
déc. 08 12:07:18 bestosprec kernel: iwlwifi 0000:00:14.3: CNVI_SCU_SEQ_DATA_DW9: 0x0
déc. 08 12:07:18 bestosprec kernel: iwlwifi 0000:00:14.3: RFIm is deactivated, reason = 4
déc. 08 12:07:18 bestosprec kernel: mei_gsc_proxy 0000:00:16.0-0f73db04-97ab-4125-b893-e904ad0d5464: bound 0000:00:02.0 (ops i915_gsc_proxy_component_ops [i915])
déc. 08 12:07:18 bestosprec kernel: OOM killer enabled.
déc. 08 12:07:18 bestosprec kernel: Restarting tasks ... done.
déc. 08 12:07:18 bestosprec kernel: random: crng reseeded on system resumption
déc. 08 12:07:18 bestosprec bluetoothd[2103]: Controller resume with wake event 0x0
déc. 08 12:07:18 bestosprec kernel: PM: suspend exit
déc. 08 12:07:18 bestosprec kernel: PM: suspend entry (s2idle)
déc. 08 12:07:18 bestosprec usbmuxd[2137]: libusb: error [udev_hotplug_event] ignoring udev action change
déc. 08 12:07:18 bestosprec kernel: Filesystems sync: 0.019 seconds
déc. 08 12:07:18 bestosprec fwupd[2804]: 11:07:18.469 FuEngine             failed to add device /sys/devices/pci0000:00/0000:00:16.0/0000:00:16.0-082ee5a7-7c25-470a-9643-0c06f0466ea1: failed to setup: failed to connect: 00cbe07e8537eec788c9f80>
déc. 08 12:07:18 bestosprec fwupd[2804]: 11:07:18.475 FuEngine             failed to add device /sys/devices/pci0000:00/0000:00:16.0/0000:00:16.0-082ee5a7-7c25-470a-9643-0c06f0466ea1: failed to setup: failed to connect: 1d10887a051b3991a3314f7>
déc. 08 12:07:18 bestosprec fwupd[2804]: 11:07:18.491 FuEngine             failed to add device /sys/devices/pci0000:00/0000:00:16.0/0000:00:16.0-309dcde8-ccb1-4062-8f78-600115a34327: failed to setup: failed to connect: 00cbe07e8537eec788c9f80>
déc. 08 12:07:18 bestosprec fwupd[2804]: 11:07:18.499 FuEngine             failed to add device /sys/devices/pci0000:00/0000:00:16.0/0000:00:16.0-309dcde8-ccb1-4062-8f78-600115a34327: failed to setup: failed to connect: 1d10887a051b3991a3314f7>
déc. 08 12:07:18 bestosprec systemd[1]: zfs-zed.service: Scheduled restart job, restart counter is at 14.
déc. 08 12:07:18 bestosprec usbmuxd[2137]: libusb: error [udev_hotplug_event] ignoring udev action change
déc. 08 12:07:19 bestosprec kernel: Freezing user space processes
déc. 08 12:07:19 bestosprec kernel: Freezing user space processes completed (elapsed 0.002 seconds)
déc. 08 12:07:19 bestosprec kernel: OOM killer disabled.
déc. 08 12:07:19 bestosprec kernel: Freezing remaining freezable tasks
déc. 08 12:07:19 bestosprec kernel: Freezing remaining freezable tasks completed (elapsed 0.051 seconds)
déc. 08 12:07:19 bestosprec kernel: printk: Suspending console(s) (use no_console_suspend to debug)
déc. 08 12:07:19 bestosprec kernel: e1000e: EEE TX LPI TIMER: 00000011
déc. 08 12:07:19 bestosprec kernel: NVRM: nvCheckOkFailedNoLog: Check failed: Out of memory [NV_ERR_NO_MEMORY] (0x00000051) returned from _memdescAllocInternal(pMemDesc) @ mem_desc.c:1353
déc. 08 12:07:19 bestosprec kernel: NVRM: nvCheckOkFailedNoLog: Check failed: Out of memory [NV_ERR_NO_MEMORY] (0x00000051) returned from _memdescAllocInternal(pMemDesc) @ mem_desc.c:1353
déc. 08 12:07:19 bestosprec kernel: NVRM: nvAssertOkFailedNoLog: Assertion failed: Out of memory [NV_ERR_NO_MEMORY] (0x00000051) returned from status @ kernel_gsp.c:4489
déc. 08 12:07:19 bestosprec kernel: NVRM: nvAssertOkFailedNoLog: Assertion failed: Out of memory [NV_ERR_NO_MEMORY] (0x00000051) returned from kgspCreateRadix3(pGpu, pKernelGsp, &pKernelGsp->pSRRadix3Descriptor, NULL, NULL, gspfwSRMeta.sizeOfS>
déc. 08 12:07:19 bestosprec kernel: NVRM: subdeviceCtrlCmdPerfSetPowerstate_KERNEL: NV2080_CTRL_CMD_PERF_SET_POWERSTATE RPC failed
déc. 08 12:07:19 bestosprec kernel: NVRM: _kperfSendPostPowerStateCallback: Error getting Aux Power State:0x62
déc. 08 12:07:19 bestosprec kernel: nvidia 0000:01:00.0: PM: pci_pm_suspend(): nv_pmops_suspend [nvidia] returns -5
déc. 08 12:07:19 bestosprec kernel: nvidia 0000:01:00.0: PM: dpm_run_callback(): pci_pm_suspend returns -5
déc. 08 12:07:19 bestosprec kernel: nvidia 0000:01:00.0: PM: failed to suspend async: error -5
déc. 08 12:07:19 bestosprec systemd[1]: Started ZFS Event Daemon (zed).
déc. 08 12:07:19 bestosprec kernel: PM: Some devices failed to suspend, or early wake event detected
déc. 08 12:07:19 bestosprec kernel: i915 0000:00:02.0: [drm] GT0: GuC firmware i915/mtl_guc_70.bin version 70.53.0
déc. 08 12:07:19 bestosprec kernel: spd5118 0-0050: PM: dpm_run_callback(): spd5118_resume [spd5118] returns -6
déc. 08 12:07:19 bestosprec kernel: spd5118 0-0050: PM: failed to resume async: error -6
déc. 08 12:07:19 bestosprec kernel: nvme nvme0: D3 entry latency set to 10 seconds
déc. 08 12:07:19 bestosprec kernel: i8042 kbd 00:03: activated
déc. 08 12:07:19 bestosprec kernel: i8042 aux 00:04: activated
déc. 08 12:07:19 bestosprec kernel: i915 0000:00:02.0: [drm] GT0: GUC: submission enabled
déc. 08 12:07:19 bestosprec kernel: i915 0000:00:02.0: [drm] GT0: GUC: SLPC enabled
déc. 08 12:07:19 bestosprec kernel: i915 0000:00:02.0: [drm] GT0: GUC: RC enabled
déc. 08 12:07:19 bestosprec kernel: i915 0000:00:02.0: [drm] GT1: GuC firmware i915/mtl_guc_70.bin version 70.53.0
déc. 08 12:07:19 bestosprec kernel: i915 0000:00:02.0: [drm] GT1: HuC firmware i915/mtl_huc_gsc.bin version 8.5.4
déc. 08 12:07:19 bestosprec kernel: nvme nvme0: 16/0/0 default/read/poll queues
déc. 08 12:07:19 bestosprec kernel: i915 0000:00:02.0: [drm] GT1: GUC: submission enabled
déc. 08 12:07:19 bestosprec kernel: i915 0000:00:02.0: [drm] GT1: GUC: SLPC enabled
déc. 08 12:07:19 bestosprec kernel: i915 0000:00:02.0: [drm] GT1: GUC: RC enabled
déc. 08 12:07:19 bestosprec kernel: mei_gsc_proxy 0000:00:16.0-0f73db04-97ab-4125-b893-e904ad0d5464: bound 0000:00:02.0 (ops i915_gsc_proxy_component_ops [i915])
déc. 08 12:07:19 bestosprec kernel: OOM killer enabled.
déc. 08 12:07:19 bestosprec kernel: Restarting tasks ... done.
déc. 08 12:07:19 bestosprec kernel: random: crng reseeded on system resumption
déc. 08 12:07:19 bestosprec fwupd[2804]: 11:07:19.907 FuEngine             failed to add device /sys/devices/pci0000:00/0000:00:16.0/0000:00:16.0-8e6a6715-9abc-4043-88ef-9e39c6f63e0f: failed to setup: failed to connect: 00cbe07e8537eec788c9f80>
déc. 08 12:07:19 bestosprec fwupd[2804]: 11:07:19.916 FuEngine             failed to add device /sys/devices/pci0000:00/0000:00:16.0/0000:00:16.0-8e6a6715-9abc-4043-88ef-9e39c6f63e0f: failed to setup: failed to connect: 1d10887a051b3991a3314f7>
déc. 08 12:07:19 bestosprec fwupd[2804]: 11:07:19.933 FuEngine             failed to add device /sys/devices/pci0000:00/0000:00:16.0/0000:00:16.0-42b3ce2f-bd9f-485a-96ae-26406230b1ff: failed to setup: failed to connect: 00cbe07e8537eec788c9f80>
déc. 08 12:07:19 bestosprec fwupd[2804]: 11:07:19.940 FuEngine             failed to add device /sys/devices/pci0000:00/0000:00:16.0/0000:00:16.0-42b3ce2f-bd9f-485a-96ae-26406230b1ff: failed to setup: failed to connect: 1d10887a051b3991a3314f7>
déc. 08 12:07:19 bestosprec zed[49558]: ZFS Event Daemon 2.3.5-1 (PID 49558)
déc. 08 12:07:19 bestosprec zed[49558]: Processing events since eid=12
déc. 08 12:07:19 bestosprec fwupd[2804]: 11:07:19.953 FuEngine             failed to add device /sys/devices/pci0000:00/0000:00:16.0/0000:00:16.0-8c2f4425-77d6-4755-aca3-891fdbc66a58: failed to setup: failed to connect: 00cbe07e8537eec788c9f80>
déc. 08 12:07:19 bestosprec zed[49573]: eid=14 class=delay pool='zpool' vdev=nvme-eui.0025380b41000f2c-part4 size=512 offset=906156249088 priority=3 err=0 flags=0x304080 delay=57384ms bookmark=900:7316:0:0
déc. 08 12:07:19 bestosprec zed[49574]: eid=13 class=delay pool='zpool' vdev=nvme-eui.0025380b41000f2c-part4 size=512 offset=800949821440 priority=3 err=0 flags=0x304080 delay=57383ms bookmark=900:90825:0:0
déc. 08 12:07:19 bestosprec fwupd[2804]: 11:07:19.959 FuEngine             failed to add device /sys/devices/pci0000:00/0000:00:16.0/0000:00:16.0-8c2f4425-77d6-4755-aca3-891fdbc66a58: failed to setup: failed to connect: 1d10887a051b3991a3314f7>
déc. 08 12:07:19 bestosprec systemd-sleep[49413]: Failed to put system to sleep. System resumed again: Input/output error
déc. 08 12:07:19 bestosprec kernel: PM: suspend exit
déc. 08 12:07:19 bestosprec bluetoothd[2103]: Controller resume with wake event 0x0
déc. 08 12:07:19 bestosprec systemd[1]: user-175.slice: Unit now thawed.
déc. 08 12:07:19 bestosprec systemd[1]: user.slice: Unit now thawed.
déc. 08 12:07:19 bestosprec systemd[1]: user-1000.slice: Unit now thawed.
déc. 08 12:07:19 bestosprec systemd[1]: user@1000.service: Unit now thawed.
déc. 08 12:07:19 bestosprec systemd[1]: session-2.scope: Unit now thawed.
déc. 08 12:07:19 bestosprec systemd-sleep[49413]: Successfully thawed unit 'user.slice'.
déc. 08 12:07:19 bestosprec fwupd[2804]: 11:07:19.984 FuEngine             failed to add device /sys/devices/pci0000:00/0000:00:16.0/0000:00:16.0-55213584-9a29-4916-badf-0fb7ed682aeb: failed to setup: failed to connect: 00cbe07e8537eec788c9f80>
déc. 08 12:07:19 bestosprec systemd[1]: systemd-suspend.service: Main process exited, code=exited, status=1/FAILURE
déc. 08 12:07:19 bestosprec systemd[1]: systemd-suspend.service: Failed with result 'exit-code'.
déc. 08 12:07:19 bestosprec systemd[1]: Failed to start System Suspend.
déc. 08 12:07:19 bestosprec systemd[1]: Dependency failed for Suspend.
déc. 08 12:07:19 bestosprec systemd[1]: suspend.target: Job suspend.target/start failed with result 'dependency'.
déc. 08 12:07:19 bestosprec systemd[1]: Stopped target Sleep.
déc. 08 12:07:19 bestosprec usbmuxd[2137]: libusb: error [udev_hotplug_event] ignoring udev action change
déc. 08 12:07:19 bestosprec systemd[1]: Starting Post-Resume Actions...
déc. 08 12:07:19 bestosprec fwupd[2804]: 11:07:19.998 FuEngine             failed to add device /sys/devices/pci0000:00/0000:00:16.0/0000:00:16.0-55213584-9a29-4916-badf-0fb7ed682aeb: failed to setup: failed to connect: 1d10887a051b3991a3314f7>
déc. 08 12:07:20 bestosprec kwin_wayland[5215]: drmModeListLessees() failed: Permission denied
déc. 08 12:07:20 bestosprec kwin_wayland[5215]: Atomic modeset test failed! Permission denied
déc. 08 12:07:20 bestosprec kwin_wayland[5215]: Applying output configuration failed!
déc. 08 12:07:20 bestosprec bluetoothd[2103]: Endpoint unregistered: sender=:1.349 path=/MediaEndpoint/A2DPSource/ldac
déc. 08 12:07:20 bestosprec bluetoothd[2103]: Endpoint unregistered: sender=:1.349 path=/MediaEndpoint/A2DPSink/aptx_hd
déc. 08 12:07:20 bestosprec fwupd[2804]: 11:07:20.026 FuEngine             failed to add device /sys/devices/pci0000:00/0000:00:16.0/0000:00:16.0-cea154ea-8ff5-4f94-9290-0bb7355a34db: failed to setup: failed to connect: 00cbe07e8537eec788c9f80>
déc. 08 12:07:20 bestosprec kwin_wayland[5215]: drmModeListLessees() failed: Permission denied
déc. 08 12:07:20 bestosprec bluetoothd[2103]: Endpoint unregistered: sender=:1.349 path=/MediaEndpoint/A2DPSource/aptx_hd
déc. 08 12:07:20 bestosprec kwin_wayland[5215]: Atomic modeset test failed! Permission denied
déc. 08 12:07:20 bestosprec bluetoothd[2103]: Endpoint unregistered: sender=:1.349 path=/MediaEndpoint/A2DPSink/aptx
déc. 08 12:07:20 bestosprec kwin_wayland[5215]: Applying output configuration failed!
déc. 08 12:07:20 bestosprec bluetoothd[2103]: Endpoint unregistered: sender=:1.349 path=/MediaEndpoint/A2DPSource/aptx
déc. 08 12:07:20 bestosprec bluetoothd[2103]: Endpoint unregistered: sender=:1.349 path=/MediaEndpoint/A2DPSink/aac
déc. 08 12:07:20 bestosprec systemd[1]: post-resume.service: Deactivated successfully.
déc. 08 12:07:20 bestosprec bluetoothd[2103]: Endpoint unregistered: sender=:1.349 path=/MediaEndpoint/A2DPSource/aac
déc. 08 12:07:20 bestosprec systemd[1]: Finished Post-Resume Actions.
déc. 08 12:07:20 bestosprec fwupd[2804]: 11:07:20.040 FuEngine             failed to add device /sys/devices/pci0000:00/0000:00:16.0/0000:00:16.0-cea154ea-8ff5-4f94-9290-0bb7355a34db: failed to setup: failed to connect: 1d10887a051b3991a3314f7>
déc. 08 12:07:20 bestosprec bluetoothd[2103]: Endpoint unregistered: sender=:1.349 path=/MediaEndpoint/A2DPSink/opus_g
déc. 08 12:07:20 bestosprec systemd[1]: Reached target Post-Resume Actions.
déc. 08 12:07:20 bestosprec bluetoothd[2103]: Endpoint unregistered: sender=:1.349 path=/MediaEndpoint/A2DPSource/opus_g
déc. 08 12:07:20 bestosprec systemd[1]: Stopped target Post-Resume Actions.
déc. 08 12:07:20 bestosprec bluetoothd[2103]: Endpoint unregistered: sender=:1.349 path=/MediaEndpoint/A2DPSink/sbc
déc. 08 12:07:20 bestosprec bluetoothd[2103]: Endpoint unregistered: sender=:1.349 path=/MediaEndpoint/A2DPSource/sbc
déc. 08 12:07:20 bestosprec bluetoothd[2103]: Endpoint unregistered: sender=:1.349 path=/MediaEndpoint/A2DPSource/aptx_ll_1
déc. 08 12:07:20 bestosprec bluetoothd[2103]: Endpoint unregistered: sender=:1.349 path=/MediaEndpoint/A2DPSource/aptx_ll_0
déc. 08 12:07:20 bestosprec bluetoothd[2103]: Endpoint unregistered: sender=:1.349 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_1
déc. 08 12:07:20 bestosprec bluetoothd[2103]: Endpoint unregistered: sender=:1.349 path=/MediaEndpoint/A2DPSource/aptx_ll_duplex_0
```
NixOS 25.11 c97c47f2bac4fa59e2cbdeba289686ae615f8ed4

Possibly relevant config:
```
{ inputs, config, pkgs, lib, ... }:
{
  # Deals with the 2 graphical cards (nvidia and igpu). We use the offload mode: to run a program on the
  # nvidia card, use "nvidia-offload yourprogram"
  # nix shell nixpkgs#pciutils -c lspci -d ::03xx
  # https://wiki.nixos.org/wiki/NVIDIA#Hybrid_graphics_with_PRIME
  # 00:02.0 VGA compatible controller: Intel Corporation Meteor Lake-P [Intel Graphics] (rev 08)
  # 01:00.0 3D controller: NVIDIA Corporation AD107GLM [RTX 2000 Ada Generation Laptop GPU] (rev a1)
  hardware.nvidia.prime = {
    offload.enable = true;
    offload.enableOffloadCmd = true;
    intelBusId = "PCI:0:2:0";
    nvidiaBusId = "PCI:1:0:0";
    #amdgpuBusId = "PCI:54:0:0"; # If you have an AMD iGPU
  };
  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [nvidia-vaapi-driver];
  };

  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    open = true; # Set to false to use the proprietary kernel module, see https://github.com/NVIDIA/open-gpu-kernel-modules#compatible-gpus. Seems like nvidia recommends now the opensource ones, at least for big centers
    # package = config.boot.kernelPackages.nvidiaPackages.stable.override {
    #   patchesOpen = [
    #     (pkgs.fetchpatch {
    #       url = "https://github.com/NVIDIA/open-gpu-kernel-modules/commit/c7e72135da83ff027755b4a61a3ff09a32fe00c3.patch";
    #       hash = "";
    #     })
    #   ];
    # };
    package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
      version = "570.153.02";
      sha256_64bit = "sha256-FIiG5PaVdvqPpnFA5uXdblH5Cy7HSmXxp6czTfpd4bY=";
      sha256_aarch64 = "sha256-FKhtEVChfw/1sV5FlFVmia/kE1HbahDJaxTlpNETlrA=";
      openSha256 = "sha256-2DpY3rgQjYFuPfTY4U/5TcrvNqsWWnsOSX0f2TfVgTs=";
      settingsSha256 = "sha256-5m6caud68Owy4WNqxlIQPXgEmbTe4kZV2vZyTWHWe+M=";
      persistencedSha256 = "sha256-OSo4Od7NmezRdGm7BLLzYseWABwNGdsomBCkOsNvOxA=";

      patches = [
        (pkgs.fetchpatch {
          url = "https://github.com/CachyOS/kernel-patches/raw/914aea4298e3744beddad09f3d2773d71839b182/6.15/misc/nvidia/0003-Workaround-nv_vm_flags_-calling-GPL-only-code.patch";
          hash = "sha256-YOTAvONchPPSVDP9eJ9236pAPtxYK5nAePNtm2dlvb4=";
          stripLen = 1;
          extraPrefix = "kernel/";
        })
      ];
      patchesOpen = [
        (pkgs.fetchpatch {
          url = "https://github.com/NVIDIA/open-gpu-kernel-modules/commit/c7e72135da83ff027755b4a61a3ff09a32fe00c3.patch";
          hash = "sha256-WDutEob4pQqHROlugx+veCDwoIx3zeYSo5ZQukCw8Uo=";
        })
      ];
    };
  };

  # https://discourse.nixos.org/t/nvidia-freezes-sometimes/63089/2
  #hardware.nvidia.powerManagement.enable = true;
  #hardware.nvidia.powerManagement.finegrained = true;
  # https://github.com/NixOS/nixpkgs/issues/402597#issuecomment-2850502039
  hardware.nvidia.powerManagement.enable = false;
  hardware.nvidia.powerManagement.finegrained = false;
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/468957
