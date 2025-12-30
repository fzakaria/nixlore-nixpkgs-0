From: "Jesin" <Jesin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-settings-daemon, gnome-shell: crash on Handsfree Bluetooth connection
Date: Tue, 30 Dec 2025 01:50:26 +0000
Message-ID: <475202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475202
X-GitHub-Login: Jesin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Whenever I connect to my JBL VIBE BEAM earbuds in Handsfree mode via Bluetooth using the GNOME Settings interface, gsd-media-keys crashes, followed shortly by gnome-shell. This ends my session, closing any apps I had open and logging me out.

If I connect in Headset mode, there is no crash yet, but when I join a voice call (whether Zoom or Discord, Firefox or Chromium) and give permissions to access the JBL VIBE BEAM's microphone, the same crash occurs.

### Steps to reproduce

Connect to an audio device with both speakers and a microphone in Handsfree mode via Bluetooth using the GNOME Settings interface. I have tested this with both "JBL VIBE BEAM" and "OpenMove by AfterShokz (AVRCP)", so it seems likely it will occur with similar Bluetooth audio devices from other brands as well.

### Expected behaviour

I should be able to use my earbuds and their microphone without crashing my desktop session.

### Screenshots

_No response_

### Relevant log output

```console
[   50.150758] jesin-nixos01 bluetoothd[783]: src/profile.c:record_cb() Unable to get Hands-Free Voice gateway SDP record: Host is down
[   50.153952] jesin-nixos01 .gnome-shell-wr[1714]: Failed to connect device "JBL VIBE BEAM": GDBus.Error:org.bluez.Error.Failed: br-connection-page-timeout
[   50.575988] jesin-nixos01 systemd[1639]: Reached target Bluetooth.
[   51.558826] jesin-nixos01 wireplumber[2078]: spa.bluez5.native: RFCOMM receive command but modem not available: AT+NREC=0
[   51.818207] jesin-nixos01 kernel: input: JBL VIBE BEAM (AVRCP) as /devices/virtual/input/input16
[   51.868780] jesin-nixos01 systemd-logind[792]: Watching system buttons on /dev/input/event14 (JBL VIBE BEAM (AVRCP))
[   53.638207] jesin-nixos01 gsd-media-keys[1860]: **
[   53.638207] jesin-nixos01 gsd-media-keys[1860]: Gvc:ERROR:../subprojects/gvc/gvc-mixer-stream.c:535:gvc_mixer_stream_get_port: code should not be reached
[   53.638207] jesin-nixos01 gsd-media-keys[1860]: Bail out! Gvc:ERROR:../subprojects/gvc/gvc-mixer-stream.c:535:gvc_mixer_stream_get_port: code should not be reached
[   53.640361] jesin-nixos01 gnome-shell[1714]: **
[   53.640361] jesin-nixos01 gnome-shell[1714]: Gvc:ERROR:../subprojects/gvc/gvc-mixer-stream.c:535:gvc_mixer_stream_get_port: code should not be reached
[   53.640361] jesin-nixos01 gnome-shell[1714]: Bail out! Gvc:ERROR:../subprojects/gvc/gvc-mixer-stream.c:535:gvc_mixer_stream_get_port: code should not be reached
[   53.640361] jesin-nixos01 gnome-shell[1714]: == Stack trace for context 0x55d5def5f150 ==
[   53.640900] jesin-nixos01 gnome-shell[1714]: #0   55d5df028aa8 i   resource:///org/gnome/shell/ui/init.js:21 (deb5938f8d0 @ 48)
[   53.650117] jesin-nixos01 systemd-coredump[2393]: Process 1860 (.gsd-media-keys) of user 1000 terminated abnormally with signal 6/ABRT, processing...
[   53.653593] jesin-nixos01 systemd[1]: Created slice Slice /system/systemd-coredump.
[   53.657388] jesin-nixos01 systemd[1]: Started Process Core Dump (PID 2393/UID 0).
[   53.658056] jesin-nixos01 systemd-coredump[2394]: Process 1714 (.gnome-shell-wr) of user 1000 terminated abnormally with signal 6/ABRT, processing...
[   53.665375] jesin-nixos01 systemd[1]: Started Process Core Dump (PID 2394/UID 0).
[   53.673701] jesin-nixos01 systemd[1]: systemd-hostnamed.service: Deactivated successfully.
[   53.770533] jesin-nixos01 systemd-timesyncd[407]: Contacted time server 23.111.186.186:123 (0.nixos.pool.ntp.org).
[   53.968325] jesin-nixos01 systemd-coredump[2395]: Process 1860 (.gsd-media-keys) of user 1000 dumped core.
                                                     
                                                     Module /nix/store/hfbys577ayqpvgwa0dws7kllr0hcbl94-gnome-settings-daemon-49.1/libexec/.gsd-media-keys-wrapped without build-id.
                                                     Module libdconfsettings.so without build-id.
                                                     Module libmp3lame.so.0 without build-id.
                                                     Module libmpg123.so.0 without build-id.
                                                     Module libopus.so.0 without build-id.
                                                     Module libvorbisenc.so.2 without build-id.
                                                     Module libFLAC.so.14 without build-id.
                                                     Module libsndfile.so.1 without build-id.
                                                     Module libxml2.so.16 without build-id.
                                                     Module libcap.so.2 without build-id.
                                                     Module libjpeg.so.62 without build-id.
                                                     Module libpng16.so.16 without build-id.
                                                     Module libogg.so.0 without build-id.
                                                     Module libvorbis.so.0 without build-id.
                                                     Module libpulsecommon-17.0.so without build-id.
                                                     Module libseccomp.so.2 without build-id.
                                                     Module libxkbregistry.so.0 without build-id.
                                                     Module libpcre2-8.so.0 without build-id.
                                                     Module libffi.so.8 without build-id.
                                                     Module libselinux.so.1 without build-id.
                                                     Module libz.so.1 without build-id.
                                                     Module libltdl.so.7 without build-id.
                                                     Module libvorbisfile.so.3 without build-id.
                                                     Module libgudev-1.0.so.0 without build-id.
                                                     Module libupower-glib.so.3 without build-id.
                                                     Module libasound.so.2 without build-id.
                                                     Module libpulse-mainloop-glib.so.0 without build-id.
                                                     Module libpulse.so.0 without build-id.
                                                     Module libcanberra.so.0 without build-id.
                                                     Module libgsd.so without build-id.
                                                     Stack trace of thread 1860:
                                                     #0  0x00007fb21909caac __pthread_kill_implementation (libc.so.6 + 0x9caac)
                                                     #1  0x00007fb21904190e raise (libc.so.6 + 0x4190e)
                                                     #2  0x00007fb219028942 abort (libc.so.6 + 0x28942)
                                                     #3  0x00007fb2194c3102 g_assertion_message.cold (libglib-2.0.so.0 + 0x24102)
                                                     #4  0x00007fb219535373 g_assertion_message_expr (libglib-2.0.so.0 + 0x96373)
                                                     #5  0x0000563fd6fdf1a4 gvc_mixer_stream_get_port (/nix/store/hfbys577ayqpvgwa0dws7kllr0hcbl94-gnome-settings-daemon-49.1/libexec/.gsd-media-keys-wrapped + 0x221a4)
                                                     #6  0x0000563fd6fd8515 gvc_mixer_control_lookup_device_from_stream (/nix/store/hfbys577ayqpvgwa0dws7kllr0hcbl94-gnome-settings-daemon-49.1/libexec/.gsd-media-keys-wrapped + 0x1b515)
                                                     #7  0x0000563fd6fd874d on_default_sink_port_notify (/nix/store/hfbys577ayqpvgwa0dws7kllr0hcbl94-gnome-settings-daemon-49.1/libexec/.gsd-media-keys-wrapped + 0x1b74d)
                                                     #8  0x00007fb2198a249e g_closure_invoke (libgobject-2.0.so.0 + 0x1849e)
                                                     #9  0x00007fb2198b7e1b signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x2de1b)
                                                     #10 0x00007fb2198b995a signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2f95a)
                                                     #11 0x00007fb2198bf7ed g_signal_emit_valist (libgobject-2.0.so.0 + 0x357ed)
                                                     #12 0x00007fb2198bf8bf g_signal_emit (libgobject-2.0.so.0 + 0x358bf)
                                                     #13 0x00007fb2198a6a54 g_object_dispatch_properties_changed (libgobject-2.0.so.0 + 0x1ca54)
                                                     #14 0x00007fb2198ab183 g_object_notify_by_pspec (libgobject-2.0.so.0 + 0x21183)
                                                     #15 0x0000563fd6fdf289 gvc_mixer_stream_set_port (/nix/store/hfbys577ayqpvgwa0dws7kllr0hcbl94-gnome-settings-daemon-49.1/libexec/.gsd-media-keys-wrapped + 0x22289)
                                                     #16 0x0000563fd6fd9e87 update_sink (/nix/store/hfbys577ayqpvgwa0dws7kllr0hcbl94-gnome-settings-daemon-49.1/libexec/.gsd-media-keys-wrapped + 0x1ce87)
                                                     #17 0x00007fb21982f094 context_get_sink_info_callback (libpulse.so.0 + 0x1f094)
                                                     #18 0x00007fb218abae18 run_action (libpulsecommon-17.0.so + 0x48e18)
                                                     #19 0x00007fb218abb1d0 pa_pdispatch_run (libpulsecommon-17.0.so + 0x491d0)
                                                     #20 0x00007fb219823107 pstream_packet_callback (libpulse.so.0 + 0x13107)
                                                     #21 0x00007fb218abdc0f do_read (libpulsecommon-17.0.so + 0x4bc0f)
                                                     #22 0x00007fb218ac0c97 do_pstream_read_write (libpulsecommon-17.0.so + 0x4ec97)
                                                     #23 0x00007fb21980c629 dispatch_func (libpulse-mainloop-glib.so.0 + 0x2629)
                                                     #24 0x00007fb2195019ed g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x629ed)
                                                     #25 0x00007fb219504e78 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65e78)
                                                     #26 0x00007fb21950570f g_main_context_iteration (libglib-2.0.so.0 + 0x6670f)
                                                     #27 0x00007fb2196feda5 g_application_run (libgio-2.0.so.0 + 0xfeda5)
                                                     #28 0x0000563fd6fd3c3f gsd_main_helper (/nix/store/hfbys577ayqpvgwa0dws7kllr0hcbl94-gnome-settings-daemon-49.1/libexec/.gsd-media-keys-wrapped + 0x16c3f)
                                                     #29 0x00007fb21902a4d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
                                                     #30 0x00007fb21902a59b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
                                                     #31 0x0000563fd6fc9a75 _start (/nix/store/hfbys577ayqpvgwa0dws7kllr0hcbl94-gnome-settings-daemon-49.1/libexec/.gsd-media-keys-wrapped + 0xca75)
                                                     
                                                     Stack trace of thread 1968:
                                                     #0  0x00007fb219114a10 ppoll (libc.so.6 + 0x114a10)
                                                     #1  0x00007fb219504f68 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65f68)
                                                     #2  0x00007fb21950570f g_main_context_iteration (libglib-2.0.so.0 + 0x6670f)
                                                     #3  0x00007fb219505761 glib_worker_main (libglib-2.0.so.0 + 0x66761)
                                                     #4  0x00007fb21953889d g_thread_proxy (libglib-2.0.so.0 + 0x9989d)
                                                     #5  0x00007fb21909a97a start_thread (libc.so.6 + 0x9a97a)
                                                     #6  0x00007fb219122d2c __clone3 (libc.so.6 + 0x122d2c)
                                                     
                                                     Stack trace of thread 1967:
                                                     #0  0x00007fb2191208bd syscall (libc.so.6 + 0x1208bd)
                                                     #1  0x00007fb219538129 g_cond_wait (libglib-2.0.so.0 + 0x99129)
                                                     #2  0x00007fb2194c8cab g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29cab)
                                                     #3  0x00007fb219538b8f g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x99b8f)
                                                     #4  0x00007fb21953889d g_thread_proxy (libglib-2.0.so.0 + 0x9989d)
                                                     #5  0x00007fb21909a97a start_thread (libc.so.6 + 0x9a97a)
                                                     #6  0x00007fb219122d2c __clone3 (libc.so.6 + 0x122d2c)
                                                     
                                                     Stack trace of thread 1969:
                                                     #0  0x00007fb219114a10 ppoll (libc.so.6 + 0x114a10)
                                                     #1  0x00007fb219504f68 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65f68)
                                                     #2  0x00007fb219505967 g_main_loop_run (libglib-2.0.so.0 + 0x66967)
                                                     #3  0x00007fb21974180e gdbus_shared_thread_func (libgio-2.0.so.0 + 0x14180e)
                                                     #4  0x00007fb21953889d g_thread_proxy (libglib-2.0.so.0 + 0x9989d)
                                                     #5  0x00007fb21909a97a start_thread (libc.so.6 + 0x9a97a)
                                                     #6  0x00007fb219122d2c __clone3 (libc.so.6 + 0x122d2c)
                                                     
                                                     Stack trace of thread 2050:
                                                     #0  0x00007fb219114a10 ppoll (libc.so.6 + 0x114a10)
                                                     #1  0x00007fb219504f68 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65f68)
                                                     #2  0x00007fb21950570f g_main_context_iteration (libglib-2.0.so.0 + 0x6670f)
                                                     #3  0x00007fb2182adacd dconf_gdbus_worker_thread (libdconfsettings.so + 0xdacd)
                                                     #4  0x00007fb21953889d g_thread_proxy (libglib-2.0.so.0 + 0x9989d)
                                                     #5  0x00007fb21909a97a start_thread (libc.so.6 + 0x9a97a)
                                                     #6  0x00007fb219122d2c __clone3 (libc.so.6 + 0x122d2c)
                                                     ELF object binary architecture: AMD x86-64
[   53.989801] jesin-nixos01 systemd[1]: systemd-coredump@0-1-2393-0.service: Deactivated successfully.
[   53.990274] jesin-nixos01 systemd[1]: systemd-coredump@0-1-2393-0.service: Consumed 306ms CPU time, 136.6M memory peak, 24K read from disk, 496K written to disk.
[   54.001464] jesin-nixos01 systemd[1639]: org.gnome.SettingsDaemon.MediaKeys.service: Main process exited, code=dumped, status=6/ABRT
[   54.022571] jesin-nixos01 systemd[1639]: org.gnome.SettingsDaemon.MediaKeys.service: Failed with result 'core-dump'.
[   54.023237] jesin-nixos01 systemd[1639]: org.gnome.SettingsDaemon.MediaKeys.service: Consumed 201ms CPU time, 66.7M memory peak.
[   54.372465] jesin-nixos01 systemd[1639]: org.gnome.SettingsDaemon.MediaKeys.service: Scheduled restart job, restart counter is at 1.
[   54.374134] jesin-nixos01 systemd[1639]: Starting GNOME keyboard shortcuts service...
[   54.446337] jesin-nixos01 systemd[1639]: Started GNOME keyboard shortcuts service.
[   54.462859] jesin-nixos01 dbus-daemon[742]: [system] Activating via systemd: service name='org.freedesktop.hostname1' unit='dbus-org.freedesktop.hostname1.service' requested by ':1.109' (uid=1000 pid=2413 comm="/nix/store/hfbys577ayqpvgwa0dws7kllr0hcbl94-gnome-")
[   54.466582] jesin-nixos01 systemd[1]: Starting Hostname Service...
[   54.521850] jesin-nixos01 systemd[1]: Started Hostname Service.
[   54.522482] jesin-nixos01 dbus-daemon[742]: [system] Successfully activated service 'org.freedesktop.hostname1'
[   54.572731] jesin-nixos01 systemd-timesyncd[407]: Contacted time server 23.111.186.186:123 (0.nixos.pool.ntp.org).
[   54.808292] jesin-nixos01 systemd-coredump[2396]: Process 1714 (.gnome-shell-wr) of user 1000 dumped core.
                                                     
                                                     Module libpixbufloader_svg.so without build-id.
                                                     Module libmp3lame.so.0 without build-id.
                                                     Module libmpg123.so.0 without build-id.
                                                     Module libopus.so.0 without build-id.
                                                     Module libvorbisenc.so.2 without build-id.
                                                     Module libFLAC.so.14 without build-id.
                                                     Module libsndfile.so.1 without build-id.
                                                     Module libpulsecommon-17.0.so without build-id.
                                                     Module libpulse-mainloop-glib.so.0 without build-id.
                                                     Module libpulse.so.0 without build-id.
                                                     Module libpipewire-module-session-manager.so without build-id.
                                                     Module libpipewire-module-metadata.so without build-id.
                                                     Module libpipewire-module-adapter.so without build-id.
                                                     Module libpipewire-module-client-device.so without build-id.
                                                     Module libpipewire-module-client-node.so without build-id.
                                                     Module libpipewire-module-protocol-native.so without build-id.
                                                     Module libpipewire-module-rt.so without build-id.
                                                     Module libspa-dbus.so without build-id.
                                                     Module libcrypt.so.2 without build-id.
                                                     Module libaccountsservice.so.0 without build-id.
                                                     Module libgeocode-glib-2.so.0 without build-id.
                                                     Module libgweather-4.so.0 without build-id.
                                                     Module libgeoclue-2.so.0 without build-id.
                                                     Module libnghttp2.so.14 without build-id.
                                                     Module libpsl.so.5 without build-id.
                                                     Module libibus-1.0.so.5 without build-id.
                                                     Module libssp.so.0 without build-id.
                                                     Module libavahi-client.so.3 without build-id.
                                                     Module libavahi-common.so.3 without build-id.
                                                     Module liblzo2.so.2 without build-id.
                                                     Module libsharpyuv.so.0 without build-id.
                                                     Module libwebp.so.7 without build-id.
                                                     Module libLerc.so.4 without build-id.
                                                     Module libdeflate.so.0 without build-id.
                                                     Module libjson-glib-1.0.so.0 without build-id.
                                                     Module libdav1d.so.7 without build-id.
                                                     Module libunwind.so.8 without build-id.
                                                     Module liborc-0.4.so.0 without build-id.
                                                     Module libcups.so.2 without build-id.
                                                     Module libtiff.so.6 without build-id.
                                                     Module libvulkan.so.1 without build-id.
                                                     Module libtinysparql-3.0.so.0 without build-id.
                                                     Module librsvg-2.so.2 without build-id.
                                                     Module libgstplay-1.0.so.0 without build-id.
                                                     Module libepoxy.so.0 without build-id.
                                                     Module libharfbuzz-subset.so.0 without build-id.
                                                     Module libupower-glib.so.3 without build-id.
                                                     Module libgnome-bluetooth-3.0.so.13 without build-id.
                                                     Module libspa-journal.so without build-id.
                                                     Module libspa-support.so without build-id.
                                                     Module libpciaccess.so.0 without build-id.
                                                     Module liblzma.so.5 without build-id.
                                                     Module libdrm_intel.so.1 without build-id.
                                                     Module libdrm_amdgpu.so.1 without build-id.
                                                     Module libxshmfence.so.1 without build-id.
                                                     Module libxcb-sync.so.1 without build-id.
                                                     Module libsensors.so.5 without build-id.
                                                     Module libzstd.so.1 without build-id.
                                                     Module libxcb-present.so.0 without build-id.
                                                     Module libxcb-dri3.so.0 without build-id.
                                                     Module libxcb-xfixes.so.0 without build-id.
                                                     Module libxcb-randr.so.0 without build-id.
                                                     Module libdconfsettings.so without build-id.
                                                     Module libbrotlicommon.so.1 without build-id.
                                                     Module libogg.so.0 without build-id.
                                                     Module libvorbis.so.0 without build-id.
                                                     Module libdatrie.so.1 without build-id.
                                                     Module libicudata.so.77 without build-id.
                                                     Module libxml2.so.16 without build-id.
                                                     Module libexpat.so.1 without build-id.
                                                     Module libbrotlidec.so.1 without build-id.
                                                     Module libbz2.so.1 without build-id.
                                                     Module libgmp.so.10 without build-id.
                                                     Module libnettle.so.8 without build-id.
                                                     Module libhogweed.so.6 without build-id.
                                                     Module libtasn1.so.6 without build-id.
                                                     Module libunistring.so.5 without build-id.
                                                     Module libidn2.so.0 without build-id.
                                                     Module libgpg-error.so.0 without build-id.
                                                     Module libmtdev.so.1 without build-id.
                                                     Module libXdmcp.so.6 without build-id.
                                                     Module libevdev.so.2 without build-id.
                                                     Module libxcb-util.so.1 without build-id.
                                                     Module libltdl.so.7 without build-id.
                                                     Module libvorbisfile.so.3 without build-id.
                                                     Module libGLX.so.0 without build-id.
                                                     Module libGLdispatch.so.0 without build-id.
                                                     Module libgraphite2.so.3 without build-id.
                                                     Module libthai.so.0 without build-id.
                                                     Module libpangoft2-1.0.so.0 without build-id.
                                                     Module libncursesw.so.6 without build-id.
                                                     Module libgcc_s.so.1 without build-id.
                                                     Module libnspr4.so without build-id.
                                                     Module libplc4.so without build-id.
                                                     Module libplds4.so without build-id.
                                                     Module libicui18n.so.77 without build-id.
                                                     Module libicuuc.so.77 without build-id.
                                                     Module libseccomp.so.2 without build-id.
                                                     Module libxkbregistry.so.0 without build-id.
                                                     Module libxcb-shm.so.0 without build-id.
                                                     Module libxcb-render.so.0 without build-id.
                                                     Module libXrender.so.1 without build-id.
                                                     Module libfreetype.so.6 without build-id.
                                                     Module libfontconfig.so.1 without build-id.
                                                     Module libgnutls.so.30 without build-id.
                                                     Module libcap.so.2 without build-id.
                                                     Module libgcrypt.so.20 without build-id.
                                                     Module libp11-kit.so.0 without build-id.
                                                     Module libgck-2.so.2 without build-id.
                                                     Module libjpeg.so.62 without build-id.
                                                     Module libpng16.so.16 without build-id.
                                                     Module libGLESv2.so.2 without build-id.
                                                     Module libdrm.so.2 without build-id.
                                                     Module libgbm.so.1 without build-id.
                                                     Module libinput.so.10 without build-id.
                                                     Module libXau.so.6 without build-id.
                                                     Module libxcb-res.so.0 without build-id.
                                                     Module libxcb.so.1 without build-id.
                                                     Module libX11-xcb.so.1 without build-id.
                                                     Module libXdamage.so.1 without build-id.
                                                     Module libXcursor.so.1 without build-id.
                                                     Module libXcomposite.so.1 without build-id.
                                                     Module libXinerama.so.1 without build-id.
                                                     Module libXrandr.so.2 without build-id.
                                                     Module libwacom.so.9 without build-id.
                                                     Module libstartup-notification-1.so.0 without build-id.
                                                     Module libgudev-1.0.so.0 without build-id.
                                                     Module libcanberra.so.0 without build-id.
                                                     Module libdisplay-info.so.3 without build-id.
                                                     Module libeis.so.1 without build-id.
                                                     Module libglycin-2.so.0 without build-id.
                                                     Module libcolord.so.2 without build-id.
                                                     Module libXi.so.6 without build-id.
                                                     Module libxkbcommon.so.0 without build-id.
                                                     Module libGL.so.1 without build-id.
                                                     Module libEGL.so.1 without build-id.
                                                     Module libharfbuzz.so.0 without build-id.
                                                     Module libpango-1.0.so.0 without build-id.
                                                     Module libpangocairo-1.0.so.0 without build-id.
                                                     Module libfribidi.so.0 without build-id.
                                                     Module liblcms2.so.2 without build-id.
                                                     Module libstdc++.so.6 without build-id.
                                                     Module libreadline.so.8 without build-id.
                                                     Module libpcre2-8.so.0 without build-id.
                                                     Module libffi.so.8 without build-id.
                                                     Module libselinux.so.1 without build-id.
                                                     Module libz.so.1 without build-id.
                                                     Module libXext.so.6 without build-id.
                                                     Module libXfixes.so.3 without build-id.
                                                     Module libnm.so.0 without build-id.
                                                     Module libpipewire-0.3.so.0 without build-id.
                                                     Module libgcr-4.so.4 without build-id.
                                                     Module libpolkit-gobject-1.so.0 without build-id.
                                                     Module libpolkit-agent-1.so.0 without build-id.
                                                     Module libX11.so.6 without build-id.
                                                     Module libgraphene-1.0.so.0 without build-id.
                                                     Stack trace of thread 1714:
                                                     #0  0x00007fc75469caac __pthread_kill_implementation (libc.so.6 + 0x9caac)
                                                     #1  0x00007fc75464190e raise (libc.so.6 + 0x4190e)
                                                     #2  0x000055d5b94600e6 dump_gjs_stack_on_signal_handler (/nix/store/lcrsxnlaf43p9ysw0vg234j3drns0v04-gnome-shell-49.2/bin/.gnome-shell-wrapped + 0x40e6)
                                                     #3  0x00007fc7546419c0 __restore_rt (libc.so.6 + 0x419c0)
                                                     #4  0x00007fc75469caac __pthread_kill_implementation (libc.so.6 + 0x9caac)
                                                     #5  0x00007fc75464190e raise (libc.so.6 + 0x4190e)
                                                     #6  0x00007fc754628942 abort (libc.so.6 + 0x28942)
                                                     #7  0x00007fc7552c3102 g_assertion_message.cold (libglib-2.0.so.0 + 0x24102)
                                                     #8  0x00007fc755335373 g_assertion_message_expr (libglib-2.0.so.0 + 0x96373)
                                                     #9  0x00007fc6e8223564 gvc_mixer_stream_get_port (libgvc.so + 0x15564)
                                                     #10 0x00007fc6e821c9d5 gvc_mixer_control_lookup_device_from_stream (libgvc.so + 0xe9d5)
                                                     #11 0x00007fc6e821cc0d on_default_sink_port_notify (libgvc.so + 0xec0d)
                                                     #12 0x00007fc75584249e g_closure_invoke (libgobject-2.0.so.0 + 0x1849e)
                                                     #13 0x00007fc755857e1b signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x2de1b)
                                                     #14 0x00007fc75585995a signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2f95a)
                                                     #15 0x00007fc75585f7ed g_signal_emit_valist (libgobject-2.0.so.0 + 0x357ed)
                                                     #16 0x00007fc75585f8bf g_signal_emit (libgobject-2.0.so.0 + 0x358bf)
                                                     #17 0x00007fc755846a54 g_object_dispatch_properties_changed (libgobject-2.0.so.0 + 0x1ca54)
                                                     #18 0x00007fc75584b183 g_object_notify_by_pspec (libgobject-2.0.so.0 + 0x21183)
                                                     #19 0x00007fc6e8223649 gvc_mixer_stream_set_port (libgvc.so + 0x15649)
                                                     #20 0x00007fc6e821e347 update_sink (libgvc.so + 0x10347)
                                                     #21 0x00007fc6e81d9094 context_get_sink_info_callback (libpulse.so.0 + 0x1f094)
                                                     #22 0x00007fc6e817ee18 run_action (libpulsecommon-17.0.so + 0x48e18)
                                                     #23 0x00007fc6e817f1d0 pa_pdispatch_run (libpulsecommon-17.0.so + 0x491d0)
                                                     #24 0x00007fc6e81cd107 pstream_packet_callback (libpulse.so.0 + 0x13107)
                                                     #25 0x00007fc6e8181c0f do_read (libpulsecommon-17.0.so + 0x4bc0f)
                                                     #26 0x00007fc6e8184c97 do_pstream_read_write (libpulsecommon-17.0.so + 0x4ec97)
                                                     #27 0x00007fc6ebff2629 dispatch_func (libpulse-mainloop-glib.so.0 + 0x2629)
                                                     #28 0x00007fc7553019ed g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x629ed)
                                                     #29 0x00007fc755304e78 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65e78)
                                                     #30 0x00007fc755305967 g_main_loop_run (libglib-2.0.so.0 + 0x66967)
                                                     #31 0x00007fc754b3594b meta_context_run_main_loop (libmutter-17.so.0 + 0x13594b)
                                                     #32 0x00007fc75481d052 ffi_call_unix64 (libffi.so.8 + 0xa052)
                                                     #33 0x00007fc75481b60d ffi_call_int (libffi.so.8 + 0x860d)
                                                     #34 0x00007fc75481c5ae ffi_call (libffi.so.8 + 0x95ae)
                                                     #35 0x00007fc754f13b06 _ZN3Gjs8Function6invokeEP9JSContextRKN2JS8CallArgsENS3_6HandleIP8JSObjectEEP11_GIArgument.localalias (libgjs.so.0 + 0xcdb06)
                                                     #36 0x00007fc754f14797 _ZN3Gjs8Function4callEP9JSContextjPN2JS5ValueE (libgjs.so.0 + 0xce797)
                                                     #37 0x00007fc75278093f _ZN2js23InternalCallOrConstructEP9JSContextRKN2JS8CallArgsENS_14MaybeConstructENS_10CallReasonE (libmozjs-140.so + 0x18093f)
                                                     #38 0x00007fc752772522 _ZN2js9InterpretEP9JSContextRNS_8RunStateE (libmozjs-140.so + 0x172522)
                                                     #39 0x00007fc7527805e3 _ZN2js9RunScriptEP9JSContextRNS_8RunStateE (libmozjs-140.so + 0x1805e3)
                                                     #40 0x00007fc752780c10 _ZN2js23InternalCallOrConstructEP9JSContextRKN2JS8CallArgsENS_14MaybeConstructENS_10CallReasonE (libmozjs-140.so + 0x180c10)
                                                     #41 0x00007fc752780f29 _ZN2js4CallEP9JSContextN2JS6HandleINS2_5ValueEEES5_RKNS_13AnyInvokeArgsENS2_13MutableHandleIS4_EENS_10CallReasonE (libmozjs-140.so + 0x180f29)
                                                     #42 0x00007fc752838521 _ZN2JS4CallEP9JSContextNS_6HandleINS_5ValueEEES4_RKNS_16HandleValueArrayENS_13MutableHandleIS3_EE (libmozjs-140.so + 0x238521)
                                                     #43 0x00007fc754f6a3a2 _ZN17GjsContextPrivate18run_main_loop_hookEv.localalias (libgjs.so.0 + 0x1243a2)
                                                     #44 0x00007fc754f6d9df _ZN17GjsContextPrivate11eval_moduleEPKcPh.localalias (libgjs.so.0 + 0x1279df)
                                                     #45 0x00007fc754f6db79 gjs_context_eval_module (libgjs.so.0 + 0x127b79)
                                                     #46 0x00007fc754f6dc89 gjs_context_eval_module_file (libgjs.so.0 + 0x127c89)
                                                     #47 0x000055d5b945f9ce main (/nix/store/lcrsxnlaf43p9ysw0vg234j3drns0v04-gnome-shell-49.2/bin/.gnome-shell-wrapped + 0x39ce)
                                                     #48 0x00007fc75462a4d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
                                                     #49 0x00007fc75462a59b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
                                                     #50 0x000055d5b945fce5 _start (/nix/store/lcrsxnlaf43p9ysw0vg234j3drns0v04-gnome-shell-49.2/bin/.gnome-shell-wrapped + 0x3ce5)
                                                     
                                                     Stack trace of thread 1716:
                                                     #0  0x00007fc7547208bd syscall (libc.so.6 + 0x1208bd)
                                                     #1  0x00007fc755338129 g_cond_wait (libglib-2.0.so.0 + 0x99129)
                                                     #2  0x00007fc7552c8cab g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29cab)
                                                     #3  0x00007fc755338b8f g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x99b8f)
                                                     #4  0x00007fc75533889d g_thread_proxy (libglib-2.0.so.0 + 0x9989d)
                                                     #5  0x00007fc75469a97a start_thread (libc.so.6 + 0x9a97a)
                                                     #6  0x00007fc754722d2c __clone3 (libc.so.6 + 0x122d2c)
                                                     
                                                     Stack trace of thread 1719:
                                                     #0  0x00007fc754714a10 ppoll (libc.so.6 + 0x114a10)
                                                     #1  0x00007fc755304f68 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65f68)
                                                     #2  0x00007fc755305967 g_main_loop_run (libglib-2.0.so.0 + 0x66967)
                                                     #3  0x00007fc75514180e gdbus_shared_thread_func (libgio-2.0.so.0 + 0x14180e)
                                                     #4  0x00007fc75533889d g_thread_proxy (libglib-2.0.so.0 + 0x9989d)
                                                     #5  0x00007fc75469a97a start_thread (libc.so.6 + 0x9a97a)
                                                     #6  0x00007fc754722d2c __clone3 (libc.so.6 + 0x122d2c)
                                                     
                                                     Stack trace of thread 1740:
                                                     #0  0x00007fc754714a10 ppoll (libc.so.6 + 0x114a10)
                                                     #1  0x00007fc755304f68 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65f68)
                                                     #2  0x00007fc755305967 g_main_loop_run (libglib-2.0.so.0 + 0x66967)
                                                     #3  0x00007fc754c226ab thread_impl_func (libmutter-17.so.0 + 0x2226ab)
                                                     #4  0x00007fc75533889d g_thread_proxy (libglib-2.0.so.0 + 0x9989d)
                                                     #5  0x00007fc75469a97a start_thread (libc.so.6 + 0x9a97a)
                                                     #6  0x00007fc754722d2c __clone3 (libc.so.6 + 0x122d2c)
                                                     
                                                     Stack trace of thread 1727:
                                                     #0  0x00007fc754714a10 ppoll (libc.so.6 + 0x114a10)
                                                     #1  0x00007fc755304f68 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65f68)
                                                     #2  0x00007fc75530570f g_main_context_iteration (libglib-2.0.so.0 + 0x6670f)
                                                     #3  0x00007fc74c1c5acd dconf_gdbus_worker_thread (libdconfsettings.so + 0xdacd)
                                                     #4  0x00007fc75533889d g_thread_proxy (libglib-2.0.so.0 + 0x9989d)
                                                     #5  0x00007fc75469a97a start_thread (libc.so.6 + 0x9a97a)
                                                     #6  0x00007fc754722d2c __clone3 (libc.so.6 + 0x122d2c)
                                                     
                                                     Stack trace of thread 1855:
                                                     #0  0x00007fc7547208bd syscall (libc.so.6 + 0x1208bd)
                                                     #1  0x00007fc755338610 g_cond_wait_until (libglib-2.0.so.0 + 0x99610)
                                                     #2  0x00007fc7552c8c6b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29c6b)
                                                     #3  0x00007fc7552c9342 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a342)
                                                     #4  0x00007fc755338f3f g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x99f3f)
                                                     #5  0x00007fc75533889d g_thread_proxy (libglib-2.0.so.0 + 0x9989d)
                                                     #6  0x00007fc75469a97a start_thread (libc.so.6 + 0x9a97a)
                                                     #7  0x00007fc754722d2c __clone3 (libc.so.6 + 0x122d2c)
                                                     
                                                     Stack trace of thread 1717:
                                                     #0  0x00007fc754714a10 ppoll (libc.so.6 + 0x114a10)
                                                     #1  0x00007fc755304f68 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65f68)
                                                     #2  0x00007fc75530570f g_main_context_iteration (libglib-2.0.so.0 + 0x6670f)
                                                     #3  0x00007fc755305761 glib_worker_main (libglib-2.0.so.0 + 0x66761)
                                                     #4  0x00007fc75533889d g_thread_proxy (libglib-2.0.so.0 + 0x9989d)
                                                     #5  0x00007fc75469a97a start_thread (libc.so.6 + 0x9a97a)
                                                     #6  0x00007fc754722d2c __clone3 (libc.so.6 + 0x122d2c)
                                                     
                                                     Stack trace of thread 1858:
                                                     #0  0x00007fc7547208bd syscall (libc.so.6 + 0x1208bd)
                                                     #1  0x00007fc755338610 g_cond_wait_until (libglib-2.0.so.0 + 0x99610)
                                                     #2  0x00007fc7552c8c6b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29c6b)
                                                     #3  0x00007fc7552c9342 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a342)
                                                     #4  0x00007fc755338f3f g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x99f3f)
                                                     #5  0x00007fc75533889d g_thread_proxy (libglib-2.0.so.0 + 0x9989d)
                                                     #6  0x00007fc75469a97a start_thread (libc.so.6 + 0x9a97a)
                                                     #7  0x00007fc754722d2c __clone3 (libc.so.6 + 0x122d2c)
                                                     
                                                     Stack trace of thread 1729:
                                                     #0  0x00007fc754697389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                     #1  0x00007fc754699e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                                     #2  0x00007fc753357987 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (libmozjs-140.so + 0xd57987)
                                                     #3  0x00007fc7528856b9 _ZN2js12HelperThread10threadLoopEPNS_18InternalThreadPoolE (libmozjs-140.so + 0x2856b9)
                                                     #4  0x00007fc752885711 _ZN2js12HelperThread10ThreadMainEPNS_18InternalThreadPoolEPS0_ (libmozjs-140.so + 0x285711)
                                                     #5  0x00007fc75287d457 _ZN2js6detail16ThreadTrampolineIRFvPNS_18InternalThreadPoolEPNS_12HelperThreadEEJRS3_S5_EE5StartEPv (libmozjs-140.so + 0x27d457)
                                                     #6  0x00007fc75469a97a start_thread (libc.so.6 + 0x9a97a)
                                                     #7  0x00007fc754722d2c __clone3 (libc.so.6 + 0x122d2c)
                                                     
                                                     Stack trace of thread 1730:
                                                     #0  0x00007fc754697389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                     #1  0x00007fc754699e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                                     #2  0x00007fc753357987 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (libmozjs-140.so + 0xd57987)
                                                     #3  0x00007fc7528856b9 _ZN2js12HelperThread10threadLoopEPNS_18InternalThreadPoolE (libmozjs-140.so + 0x2856b9)
                                                     #4  0x00007fc752885711 _ZN2js12HelperThread10ThreadMainEPNS_18InternalThreadPoolEPS0_ (libmozjs-140.so + 0x285711)
                                                     #5  0x00007fc75287d457 _ZN2js6detail16ThreadTrampolineIRFvPNS_18InternalThreadPoolEPNS_12HelperThreadEEJRS3_S5_EE5StartEPv (libmozjs-140.so + 0x27d457)
                                                     #6  0x00007fc75469a97a start_thread (libc.so.6 + 0x9a97a)
                                                     #7  0x00007fc754722d2c __clone3 (libc.so.6 + 0x122d2c)
                                                     
                                                     Stack trace of thread 1731:
                                                     #0  0x00007fc754697389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                     #1  0x00007fc754699e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                                     #2  0x00007fc753357987 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (libmozjs-140.so + 0xd57987)
                                                     #3  0x00007fc7528856b9 _ZN2js12HelperThread10threadLoopEPNS_18InternalThreadPoolE (libmozjs-140.so + 0x2856b9)
                                                     #4  0x00007fc752885711 _ZN2js12HelperThread10ThreadMainEPNS_18InternalThreadPoolEPS0_ (libmozjs-140.so + 0x285711)
                                                     #5  0x00007fc75287d457 _ZN2js6detail16ThreadTrampolineIRFvPNS_18InternalThreadPoolEPNS_12HelperThreadEEJRS3_S5_EE5StartEPv (libmozjs-140.so + 0x27d457)
                                                     #6  0x00007fc75469a97a start_thread (libc.so.6 + 0x9a97a)
                                                     #7  0x00007fc754722d2c __clone3 (libc.so.6 + 0x122d2c)
                                                     
                                                     Stack trace of thread 1743:
                                                     #0  0x00007fc754697389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                     #1  0x00007fc754699e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                                     #2  0x00007fc7212c2459 cnd_wait (libgallium-25.3.2.so + 0x6c2459)
                                                     #3  0x00007fc721286bcb util_queue_thread_func (libgallium-25.3.2.so + 0x686bcb)
                                                     #4  0x00007fc7212c2388 impl_thrd_routine (libgallium-25.3.2.so + 0x6c2388)
                                                     #5  0x00007fc75469a97a start_thread (libc.so.6 + 0x9a97a)
                                                     #6  0x00007fc754722d2c __clone3 (libc.so.6 + 0x122d2c)
                                                     
                                                     Stack trace of thread 1748:
                                                     #0  0x00007fc754697389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                     #1  0x00007fc754699e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                                     #2  0x00007fc7212c2459 cnd_wait (libgallium-25.3.2.so + 0x6c2459)
                                                     #3  0x00007fc721286bcb util_queue_thread_func (libgallium-25.3.2.so + 0x686bcb)
                                                     #4  0x00007fc7212c2388 impl_thrd_routine (libgallium-25.3.2.so + 0x6c2388)
                                                     #5  0x00007fc75469a97a start_thread (libc.so.6 + 0x9a97a)
                                                     #6  0x00007fc754722d2c __clone3 (libc.so.6 + 0x122d2c)
                                                     
                                                     Stack trace of thread 1728:
                                                     #0  0x00007fc754697389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                     #1  0x00007fc754699e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                                     #2  0x00007fc753357987 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (libmozjs-140.so + 0xd57987)
                                                     #3  0x00007fc7528856b9 _ZN2js12HelperThread10threadLoopEPNS_18InternalThreadPoolE (libmozjs-140.so + 0x2856b9)
                                                     #4  0x00007fc752885711 _ZN2js12HelperThread10ThreadMainEPNS_18InternalThreadPoolEPS0_ (libmozjs-140.so + 0x285711)
                                                     #5  0x00007fc75287d457 _ZN2js6detail16ThreadTrampolineIRFvPNS_18InternalThreadPoolEPNS_12HelperThreadEEJRS3_S5_EE5StartEPv (libmozjs-140.so + 0x27d457)
                                                     #6  0x00007fc75469a97a start_thread (libc.so.6 + 0x9a97a)
                                                     #7  0x00007fc754722d2c __clone3 (libc.so.6 + 0x122d2c)
                                                     
                                                     Stack trace of thread 1837:
                                                     #0  0x00007fc7547208bd syscall (libc.so.6 + 0x1208bd)
                                                     #1  0x00007fc751c44426 _ZN3std3sys4sync5mutex5futex5Mutex14lock_contended17h3b4ebf8df038c111E (libglycin-2.so.0 + 0x44426)
                                                     #2  0x00007fc751d79581 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h68a9eedd6e49b0ceE (libglycin-2.so.0 + 0x179581)
                                                     #3  0x00007fc751d78fe3 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hf21cb8241905e21fE (libglycin-2.so.0 + 0x178fe3)
                                                     #4  0x00007fc751ea9bc1 _ZN3std3sys6thread4unix6Thread3new12thread_start17he6fbaf4c507560edE (libglycin-2.so.0 + 0x2a9bc1)
                                                     #5  0x00007fc75469a97a start_thread (libc.so.6 + 0x9a97a)
                                                     #6  0x00007fc754722d2c __clone3 (libc.so.6 + 0x122d2c)
                                                     
                                                     Stack trace of thread 2207:
                                                     #0  0x00007fc7547208bd syscall (libc.so.6 + 0x1208bd)
                                                     #1  0x00007fc755338129 g_cond_wait (libglib-2.0.so.0 + 0x99129)
                                                     #2  0x00007fc7552c8cab g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29cab)
                                                     #3  0x00007fc7552c91a8 g_async_queue_pop (libglib-2.0.so.0 + 0x2a1a8)
                                                     #4  0x00007fc750930935 fc_thread_func (libpangoft2-1.0.so.0 + 0xe935)
                                                     #5  0x00007fc75533889d g_thread_proxy (libglib-2.0.so.0 + 0x9989d)
                                                     #6  0x00007fc75469a97a start_thread (libc.so.6 + 0x9a97a)
                                                     #7  0x00007fc754722d2c __clone3 (libc.so.6 + 0x122d2c)
                                                     
                                                     Stack trace of thread 1742:
                                                     #0  0x00007fc754697389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                     #1  0x00007fc754699e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                                     #2  0x00007fc7212c2459 cnd_wait (libgallium-25.3.2.so + 0x6c2459)
                                                     #3  0x00007fc721286bcb util_queue_thread_func (libgallium-25.3.2.so + 0x686bcb)
                                                     #4  0x00007fc7212c2388 impl_thrd_routine (libgallium-25.3.2.so + 0x6c2388)
                                                     #5  0x00007fc75469a97a start_thread (libc.so.6 + 0x9a97a)
                                                     #6  0x00007fc754722d2c __clone3 (libc.so.6 + 0x122d2c)
                                                     
                                                     Stack trace of thread 1747:
                                                     #0  0x00007fc754697389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                     #1  0x00007fc754699e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                                     #2  0x00007fc7212c2459 cnd_wait (libgallium-25.3.2.so + 0x6c2459)
                                                     #3  0x00007fc721286bcb util_queue_thread_func (libgallium-25.3.2.so + 0x686bcb)
                                                     #4  0x00007fc7212c2388 impl_thrd_routine (libgallium-25.3.2.so + 0x6c2388)
                                                     #5  0x00007fc75469a97a start_thread (libc.so.6 + 0x9a97a)
                                                     #6  0x00007fc754722d2c __clone3 (libc.so.6 + 0x122d2c)
                                                     
                                                     Stack trace of thread 1749:
                                                     #0  0x00007fc754697389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                     #1  0x00007fc754699e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                                     #2  0x00007fc7212c2459 cnd_wait (libgallium-25.3.2.so + 0x6c2459)
                                                     #3  0x00007fc721286bcb util_queue_thread_func (libgallium-25.3.2.so + 0x686bcb)
                                                     #4  0x00007fc7212c2388 impl_thrd_routine (libgallium-25.3.2.so + 0x6c2388)
                                                     #5  0x00007fc75469a97a start_thread (libc.so.6 + 0x9a97a)
                                                     #6  0x00007fc754722d2c __clone3 (libc.so.6 + 0x122d2c)
                                                     
                                                     Stack trace of thread 1751:
                                                     #0  0x00007fc754714a10 ppoll (libc.so.6 + 0x114a10)
                                                     #1  0x00007fc755304f68 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65f68)
                                                     #2  0x00007fc755305967 g_main_loop_run (libglib-2.0.so.0 + 0x66967)
                                                     #3  0x00007fc754c1d54c input_thread (libmutter-17.so.0 + 0x21d54c)
                                                     #4  0x00007fc75533889d g_thread_proxy (libglib-2.0.so.0 + 0x9989d)
                                                     #5  0x00007fc75469a97a start_thread (libc.so.6 + 0x9a97a)
                                                     #6  0x00007fc754722d2c __clone3 (libc.so.6 + 0x122d2c)
                                                     
                                                     Stack trace of thread 1836:
                                                     #0  0x00007fc751d79cf3 _ZN8async_io7reactor11ReactorLock5react17ha4d60aff3c8dc4e0E (libglycin-2.so.0 + 0x179cf3)
                                                     #1  0x00007fc751d704d2 _ZN21async_global_executor9threading16thread_main_loop17h4f2b5931795f2f51E (libglycin-2.so.0 + 0x1704d2)
                                                     #2  0x00007fc751d6e7f9 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h943b5365a29c0fcdE (libglycin-2.so.0 + 0x16e7f9)
                                                     #3  0x00007fc751d6e658 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h9b410ee47888be4fE (libglycin-2.so.0 + 0x16e658)
                                                     #4  0x00007fc751ea9bc1 _ZN3std3sys6thread4unix6Thread3new12thread_start17he6fbaf4c507560edE (libglycin-2.so.0 + 0x2a9bc1)
                                                     #5  0x00007fc75469a97a start_thread (libc.so.6 + 0x9a97a)
                                                     #6  0x00007fc754722d2c __clone3 (libc.so.6 + 0x122d2c)
                                                     
                                                     Stack trace of thread 1750:
                                                     #0  0x00007fc754697389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                     #1  0x00007fc754699e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                                     #2  0x00007fc7212c2459 cnd_wait (libgallium-25.3.2.so + 0x6c2459)
                                                     #3  0x00007fc721286bcb util_queue_thread_func (libgallium-25.3.2.so + 0x686bcb)
                                                     #4  0x00007fc7212c2388 impl_thrd_routine (libgallium-25.3.2.so + 0x6c2388)
                                                     #5  0x00007fc75469a97a start_thread (libc.so.6 + 0x9a97a)
                                                     #6  0x00007fc754722d2c __clone3 (libc.so.6 + 0x122d2c)
                                                     
                                                     Stack trace of thread 2175:
                                                     #0  0x00007fc7547231fa epoll_wait (libc.so.6 + 0x1231fa)
                                                     #1  0x00007fc7384c50a2 impl_pollfd_wait (libspa-support.so + 0x1e0a2)
                                                     #2  0x00007fc7384aef5f loop_iterate (libspa-support.so + 0x7f5f)
                                                     #3  0x00007fc7541d1947 do_loop (libpipewire-0.3.so.0 + 0xbe947)
                                                     #4  0x00007fc75469a97a start_thread (libc.so.6 + 0x9a97a)
                                                     #5  0x00007fc754722d2c __clone3 (libc.so.6 + 0x122d2c)
                                                     ELF object binary architecture: AMD x86-64
[   54.860263] jesin-nixos01 systemd[1]: systemd-coredump@1-4097-2394-0.service: Deactivated successfully.
```

### Additional context

Rollback to addf7cf5f383a3101ecfba091b98d0a1263dc9b8 allows me to use these earbuds in Handsfree mode without problems. (The logs still contain lines of the form `kernel: Bluetooth: hci0: corrupted SCO packet`, but when I join a voice call I can still hear people and be heard, so without looking at the logs I never would have noticed.) The crash occurs consistently on c0b0e0fddf73fd517c3471e546c0df87a42d53f4. I have not bisected any further than that.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05pre917670.c0b0e0fddf73`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/aih6qclhzn2q0r2m62l9pf7w0g03k1rl-nixos/nixos`

### Notify maintainers

@bobby285271 @dasj19 @hedning @jtojnar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475202
