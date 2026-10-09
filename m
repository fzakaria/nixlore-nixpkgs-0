From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: monado: User service dumps core
Date: Fri, 09 Oct 2026 19:01:16 +0000
Message-ID: <572217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572217
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The service reports an error about a "duplicate" USB device which `lsusb` doesn't see, seems to ignore that to continue running, and crashes.

### Steps to reproduce

`systemctl --user start monado.service`

### Expected behaviour

No error.

### Screenshots

_No response_

### Relevant log output

```console
systemd[2773]: Started Monado XR runtime service module.
monado-service[8181]: XRT_JSON_LOG=FALSE (nil)
monado-service[8181]: XRT_METRICS_FILE=(null) (nil)
monado-service[8181]: XRT_LOG=warn (nil)
monado-service[8181]: IPC_EXIT_ON_DISCONNECT=FALSE (off)
monado-service[8181]: IPC_LOG=info (nil)
monado-service[8181]:  INFO [ipc_server_main_common] Monado(XRT) by Collabora et al 'GIT-NOTFOUND' starting up...
monado-service[8181]: XRT_NO_STDIN=FALSE (nil)
monado-service[8181]: XRT_DEBUG_GUI=FALSE (nil)
monado-service[8181]: IPC_EXIT_WHEN_IDLE=FALSE (nil)
monado-service[8181]: IPC_EXIT_WHEN_IDLE_DELAY_MS=5000 (nil)
monado-service[8181]: PROBER_LOG=info (nil)
monado-service[8181]: XRT_TRACK_VARIABLES=FALSE (nil)
monado-service[8181]: QWERTY_ENABLE=FALSE (nil)
monado-service[8181]: SIMULATED_ENABLE=FALSE (nil)
monado-service[8181]: PSVR_ENABLE=TRUE (nil)
monado-service[8181]: PSVR_LOG=warn (nil)
monado-service[8181]: ARDUINO_ENABLE=TRUE (nil)
monado-service[8181]: DAYDREAM_ENABLE=TRUE (nil)
monado-service[8181]: QWERTY_ENABLE=FALSE (nil)
monado-service[8181]:  INFO [print_linux_end_user_started_information]
monado-service[8181]: ################################################################################
monado-service[8181]: #                                                                              #
monado-service[8181]: #                        The Monado service has started.                       #
monado-service[8181]: #                                                                              #
monado-service[8181]: ################################################################################
monado-service[8181]: ERROR [p_dev_get_usb_dev] USB device with same address but different vendor and product found!
monado-service[8181]:         vendor:  046d 046d
monado-service[8181]:         product: c52f 4057
monado-service[8181]: P_OVERRIDE_ACTIVE_CONFIG=(null) (nil)
monado-service[8181]: SIMULA_CONFIG_PATH=(null) (nil)
monado-service[8181]: STEAMVR_LH_ENABLE=TRUE (1)
monado-service[8181]: LIGHTHOUSE_LOG=info (nil)
monado-service[8181]:  INFO [steamvr_lh_create_devices] Found SteamVR install: /home/victor/.local/share/Steam/steamapps/common/SteamVR
monado-service[8181]: LH_LOAD_SLIMEVR=FALSE (nil)
monado-service[8181]: LH_DEFAULT_BRIGHTNESS=1.000000 (nil)
systemd-coredump[8213]: [🡕] Process 8181 (monado-service) of user 1000 dumped core.

                        Module libFLAC.so.14 without build-id.
                        Module libsndfile.so.1 without build-id.
                        Module libGLdispatch.so.0 without build-id.
                        Module libpulsecommon-17.0.so without build-id.
                        Module libsamplerate.so.0 without build-id.
                        Module libdecor-0.so.0 without build-id.
                        Module libxkbcommon.so.0 without build-id.
                        Module libEGL.so.1 without build-id.
                        Module libgbm.so.1 without build-id.
                        Module libXrender.so.1 without build-id.
                        Module libpulse.so.0 without build-id.
                        Module libjack.so.0 without build-id.
                        Module libXtst.so.6 without build-id.
                        Module libXss.so.1 without build-id.
                        Module libXrandr.so.2 without build-id.
                        Module libXfixes.so.3 without build-id.
                        Module libXi.so.6 without build-id.
                        Module libXcursor.so.1 without build-id.
                        Module libXext.so.6 without build-id.
                        Module libSDL3.so.0 without build-id.
                        Module libgraphite2.so.3 without build-id.
                        Module libexpat.so.1 without build-id.
                        Module liblcms2.so.2 without build-id.
                        Module libv4lconvert.so.0 without build-id.
                        Module libzimg.so.2 without build-id.
                        Module libvidstab.so.1.2 without build-id.
                        Module libass.so.9 without build-id.
                        Module libfribidi.so.0 without build-id.
                        Module libharfbuzz.so.0 without build-id.
                        Module libmbedcrypto.so.16 without build-id.
                        Module libnettle.so.8 without build-id.
                        Module libhogweed.so.6 without build-id.
                        Module libtasn1.so.6 without build-id.
                        Module libunistring.so.5 without build-id.
                        Module libidn2.so.0 without build-id.
                        Module libp11-kit.so.0 without build-id.
                        Module libfreetype.so.6 without build-id.
                        Module libfontconfig.so.1 without build-id.
                        Module libvorbisfile.so.3 without build-id.
                        Module libnuma.so.1 without build-id.
                        Module libogg.so.0 without build-id.
                        Module libmpg123.so.0 without build-id.
                        Module libvmaf.so.3 without build-id.
                        Module libsoxr.so.0 without build-id.
                        Module libImath-3_2.so.30 without build-id.
                        Module libIex-3_5.so.34 without build-id.
                        Module libOpenEXRCore-3_5.so.34 without build-id.
                        Module libIlmThread-3_5.so.34 without build-id.
                        Module libbrotlienc.so.1 without build-id.
                        Module libbrotlicommon.so.1 without build-id.
                        Module libbrotlidec.so.1 without build-id.
                        Module libhwy.so.1 without build-id.
                        Module libjxl_cms.so.0.12 without build-id.
                        Module libzstd.so.1 without build-id.
                        Module libLerc.so.4 without build-id.
                        Module libdeflate.so.0 without build-id.
                        Module libsharpyuv.so.0 without build-id.
                        Module libv4l2.so.0 without build-id.
                        Module libasound.so.2 without build-id.
                        Module libavfilter.so.11 without build-id.
                        Module libva-drm.so.2 without build-id.
                        Module libssh.so.4 without build-id.
                        Module libsrt.so.1.5 without build-id.
                        Module librist.so.4 without build-id.
                        Module libgnutls.so.30 without build-id.
                        Module libgmp.so.10 without build-id.
                        Module libbluray.so.3 without build-id.
                        Module libopenmpt.so.0 without build-id.
                        Module libbz2.so.1 without build-id.
                        Module libxml2.so.16 without build-id.
                        Module libva.so.2 without build-id.
                        Module libxvidcore.so.4 without build-id.
                        Module libx265.so.216 without build-id.
                        Module libx264.so.165 without build-id.
                        Module libvorbisenc.so.2 without build-id.
                        Module libvorbis.so.0 without build-id.
                        Module libtheoradec.so.2 without build-id.
                        Module libtheoraenc.so.2 without build-id.
                        Module libSvtAv1Enc.so.4 without build-id.
                        Module libspeex.so.1 without build-id.
                        Module libopus.so.0 without build-id.
                        Module liboapv.so.2 without build-id.
                        Module libmp3lame.so.0 without build-id.
                        Module libaom.so.3 without build-id.
                        Module libzvbi.so.0 without build-id.
                        Module libdav1d.so.7 without build-id.
                        Module liblzma.so.5 without build-id.
                        Module libvpx.so.12 without build-id.
                        Module libswresample.so.6 without build-id.
                        Module libabsl_log_severity.so.2608.0.0 without build-id.
                        Module libabsl_raw_logging_internal.so.2608.0.0 without build-id.
                        Module libabsl_throw_delegate.so.2608.0.0 without build-id.
                        Module libabsl_hardening.so.2608.0.0 without build-id.
                        Module libabsl_spinlock_wait.so.2608.0.0 without build-id.
                        Module libabsl_base.so.2608.0.0 without build-id.
                        Module libabsl_strings_internal.so.2608.0.0 without build-id.
                        Module libabsl_source_location.so.2608.0.0 without build-id.
                        Module libabsl_int128.so.2608.0.0 without build-id.
                        Module libabsl_strings.so.2608.0.0 without build-id.
                        Module libabsl_str_format_internal.so.2608.0.0 without build-id.
                        Module libabsl_utf8_for_code_point.so.2608.0.0 without build-id.
                        Module libabsl_decode_rust_punycode.so.2608.0.0 without build-id.
                        Module libabsl_demangle_rust.so.2608.0.0 without build-id.
                        Module libabsl_demangle_internal.so.2608.0.0 without build-id.
                        Module libabsl_malloc_internal.so.2608.0.0 without build-id.
                        Module libabsl_debugging_internal.so.2608.0.0 without build-id.
                        Module libabsl_symbolize.so.2608.0.0 without build-id.
                        Module libabsl_strerror.so.2608.0.0 without build-id.
                        Module libabsl_leak_check.so.2608.0.0 without build-id.
                        Module libabsl_stacktrace.so.2608.0.0 without build-id.
                        Module libabsl_base_cpu_detect.so.2608.0.0 without build-id.
                        Module libabsl_crc_internal.so.2608.0.0 without build-id.
                        Module libabsl_crc32c.so.2608.0.0 without build-id.
                        Module libabsl_crc_cord_state.so.2608.0.0 without build-id.
                        Module libabsl_tracing_internal.so.2608.0.0 without build-id.
                        Module libabsl_time_zone.so.2608.0.0 without build-id.
                        Module libabsl_civil_time.so.2608.0.0 without build-id.
                        Module libabsl_time.so.2608.0.0 without build-id.
                        Module libabsl_kernel_timeout_internal.so.2608.0.0 without build-id.
                        Module libabsl_graphcycles_internal.so.2608.0.0 without build-id.
                        Module libabsl_synchronization.so.2608.0.0 without build-id.
                        Module libabsl_cordz_handle.so.2608.0.0 without build-id.
                        Module libabsl_exponential_biased.so.2608.0.0 without build-id.
                        Module libabsl_cordz_functions.so.2608.0.0 without build-id.
                        Module libabsl_city.so.2608.0.0 without build-id.
                        Module libabsl_cord_internal.so.2608.0.0 without build-id.
                        Module libabsl_cordz_info.so.2608.0.0 without build-id.
                        Module libabsl_cord.so.2608.0.0 without build-id.
                        Module libabsl_status.so.2608.0.0 without build-id.
                        Module libabsl_random_seed_gen_exception.so.2608.0.0 without build-id.
                        Module libabsl_random_internal_seed_material.so.2608.0.0 without build-id.
                        Module libabsl_random_internal_platform.so.2608.0.0 without build-id.
                        Module libabsl_random_internal_randen_slow.so.2608.0.0 without build-id.
                        Module libabsl_random_internal_randen_hwaes_impl.so.2608.0.0 without build-id.
                        Module libabsl_random_internal_randen_hwaes.so.2608.0.0 without build-id.
                        Module libabsl_random_internal_randen.so.2608.0.0 without build-id.
                        Module libabsl_random_internal_entropy_pool.so.2608.0.0 without build-id.
                        Module libabsl_random_seed_sequences.so.2608.0.0 without build-id.
                        Module libabsl_random_distributions.so.2608.0.0 without build-id.
                        Module libabsl_hashtablez_sampler.so.2608.0.0 without build-id.
                        Module libabsl_raw_hash_set.so.2608.0.0 without build-id.
                        Module libabsl_log_internal_globals.so.2608.0.0 without build-id.
                        Module libabsl_log_internal_fnmatch.so.2608.0.0 without build-id.
                        Module libabsl_vlog_config_internal.so.2608.0.0 without build-id.
                        Module libabsl_log_globals.so.2608.0.0 without build-id.
                        Module libabsl_flags_commandlineflag_internal.so.2608.0.0 without build-id.
                        Module libabsl_flags_commandlineflag.so.2608.0.0 without build-id.
                        Module libabsl_flags_private_handle_accessor.so.2608.0.0 without build-id.
                        Module libabsl_flags_program_name.so.2608.0.0 without build-id.
                        Module libabsl_flags_config.so.2608.0.0 without build-id.
                        Module libabsl_flags_reflection.so.2608.0.0 without build-id.
                        Module libabsl_flags_marshalling.so.2608.0.0 without build-id.
                        Module libabsl_flags_internal.so.2608.0.0 without build-id.
                        Module libabsl_log_internal_proto.so.2608.0.0 without build-id.
                        Module libabsl_log_entry.so.2608.0.0 without build-id.
                        Module libabsl_log_sink.so.2608.0.0 without build-id.
                        Module libabsl_log_internal_log_sink_set.so.2608.0.0 without build-id.
                        Module libabsl_log_internal_structured_proto.so.2608.0.0 without build-id.
                        Module libabsl_log_internal_format.so.2608.0.0 without build-id.
                        Module libabsl_examine_stack.so.2608.0.0 without build-id.
                        Module libabsl_log_internal_nullguard.so.2608.0.0 without build-id.
                        Module libabsl_log_internal_conditions.so.2608.0.0 without build-id.
                        Module libabsl_log_internal_check_op.so.2608.0.0 without build-id.
                        Module libabsl_statusor.so.2608.0.0 without build-id.
                        Module libabsl_log_initialize.so.2608.0.0 without build-id.
                        Module libabsl_die_if_null.so.2608.0.0 without build-id.
                        Module libgfortran.so.5 without build-id.
                        Module libpcre2-8.so.0 without build-id.
                        Module libunwind.so.8 without build-id.
                        Module liborc-0.4.so.0 without build-id.
                        Module libjsoncpp.so.27 without build-id.
                        Module libopenblas.so.0 without build-id.
                        Module libOpenCL.so.1 without build-id.
                        Module libabsl_hash.so.2608.0.0 without build-id.
                        Module libabsl_log_internal_message.so.2608.0.0 without build-id.
                        Module libgomp.so.1 without build-id.
                        Module libOpenEXR-3_5.so.34 without build-id.
                        Module libopenjp2.so.7 without build-id.
                        Module libjxl_threads.so.0.12 without build-id.
                        Module libjxl.so.0.12 without build-id.
                        Module libtiff.so.6 without build-id.
                        Module libpng16.so.16 without build-id.
                        Module libwebpdemux.so.2 without build-id.
                        Module libwebpmux.so.3 without build-id.
                        Module libwebp.so.7 without build-id.
                        Module libavdevice.so.62 without build-id.
                        Module libswscale.so.9 without build-id.
                        Module libavutil.so.60 without build-id.
                        Module libavformat.so.62 without build-id.
                        Module libavcodec.so.62 without build-id.
                        Module libffi.so.8 without build-id.
                        Module libXdmcp.so.6 without build-id.
                        Module libXau.so.6 without build-id.
                        Module liblapacke.so.3 without build-id.
                        Module libcblas.so.3 without build-id.
                        Module libmd.so.0 without build-id.
                        Module libgcc_s.so.1 without build-id.
                        Module libstdc++.so.6 without build-id.
                        Module libcjson.so.1 without build-id.
                        Module libopenvr_api.so without build-id.
                        Module libopencv_core.so.413 without build-id.
                        Module libopencv_imgproc.so.413 without build-id.
                        Module libopencv_dnn.so.413 without build-id.
                        Module libopencv_flann.so.413 without build-id.
                        Module libopencv_features2d.so.413 without build-id.
                        Module libopencv_calib3d.so.413 without build-id.
                        Module libopencv_video.so.413 without build-id.
                        Module libopencv_imgcodecs.so.413 without build-id.
                        Module libopencv_videoio.so.413 without build-id.
                        Module libopencv_highgui.so.413 without build-id.
                        Module libjpeg.so.62 without build-id.
                        Module libSDL2-2.0.so.0 without build-id.
                        Module libvulkan.so.1 without build-id.
                        Module libdrm.so.2 without build-id.
                        Module libxcb.so.1 without build-id.
                        Module libX11.so.6 without build-id.
                        Module libX11-xcb.so.1 without build-id.
                        Module libxcb-randr.so.0 without build-id.
                        Module libsurvive.so.0 without build-id.
                        Module libz.so.1 without build-id.
                        Module librealsense2.so.2.57 without build-id.
                        Module libhidapi-libusb.so.0 without build-id.
                        Module libbluetooth.so.3 without build-id.
                        Module libusb-1.0.so.0 without build-id.
                        Module libuvc.so.0 without build-id.
                        Module libbsd.so.0 without build-id.
                        Module monado-service without build-id.
                        Stack trace of thread 8181:
                        #0  0x0000000000000000 n/a (n/a + 0x0)
                        #1  0x00005cdf5f3e8338 _ZN7Context6createERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEES7_St6vectorIPN2vr28IServerTrackedDeviceProviderESaISB_EE (monado-service + 0xab338)
                        #2  0x00005cdf5f3ebf5c steamvr_lh_create_devices (monado-service + 0xaef5c)
                        #3  0x00005cdf5f385fc5 steamvr_open_system (monado-service + 0x48fc5)
                        #4  0x00005cdf5f38004e p_create_system (monado-service + 0x4304e)
                        #5  0x00005cdf5f8b7157 u_system_devices_create_from_prober (monado-service + 0x57a157)
                        #6  0x00005cdf5f37c545 t_instance_create_system (monado-service + 0x3f545)
                        #7  0x00005cdf5f370273 ipc_server_init_system_if_available_locked (monado-service + 0x33273)
                        #8  0x00005cdf5f371f50 ipc_server_main_common (monado-service + 0x34f50)
                        #9  0x00005cdf5f372411 ipc_server_main (monado-service + 0x35411)
                        #10 0x00005cdf5f366666 main (monado-service + 0x29666)
                        #11 0x000075d49482b391 __libc_start_call_main (libc.so.6 + 0x2b391)
                        #12 0x000075d49482b4a8 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b4a8)
                        #13 0x00005cdf5f369585 _start (monado-service + 0x2c585)

                        Stack trace of thread 8211:
                        #0  0x000075d4948a84f2 __syscall_cancel_arch (libc.so.6 + 0xa84f2)
                        #1  0x000075d49491b905 __poll (libc.so.6 + 0x11b905)
                        #2  0x000075d499cf3904 linux_udev_event_thread_main (libusb-1.0.so.0 + 0x16904)
                        #3  0x000075d49489f7d1 start_thread (libc.so.6 + 0x9f7d1)
                        #4  0x000075d49492bb1c __clone3 (libc.so.6 + 0x12bb1c)
                        ELF object binary architecture: AMD x86-64
monado.service: Main process exited, code=dumped, status=11/SEGV
monado.service: Failed with result 'core-dump'.
```

### Additional context

I tried rebooting and [re-plugging the VR headset](https://github.com/nix-community/nixpkgs-xr/issues/138#issuecomment-2159812624).

[Configuration](https://gitlab.com/engmark/root/-/merge_requests/1388/diffs)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.55, NixOS, 26.11 (Zokor), 26.11.20261008.e7439b6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/2010s04mqpq7q1kch0ddc9b429s2vh9v-source`

### Notify maintainers

@Scrumplex 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/572217
