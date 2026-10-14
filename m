From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvino: disable LTO on aarch64
Date: Wed, 14 Oct 2026 09:02:03 +0000
Message-ID: <573300.c6164769361@nixpkgs.nixlore.dev>
In-Reply-To: <573300@nixpkgs.nixlore.dev>
References: <573300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573300#issuecomment-6164769361
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Faulting PC from coredump:
```
   #0  0x0000e3a1e2fb3a44 n/a (libopenvino_arm_cpu_plugin.so + 0x1e93a44)
   #1  0x0000e3a1e30728bc n/a (libopenvino_arm_cpu_plugin.so + 0x1f528bc)
   #2  0x0000e3a1e2eee6b0 n/a (libopenvino_arm_cpu_plugin.so + 0x1dce6b0)
```
```
nix-shell -p binutils --run 'objdump -d --start-address=$((0x1e93a44-24)) --stop-address=$((0x1e93a44+8))
 /nix/store/w9kp4qfrdls89mfa3ngd1w60fpm62zf2-openvino-2026.4.0-lib/lib/openvino/libopenvino_arm_cpu_plugin.so | tail -25'
```
```
   0000000001e93a2c <create_extensions@@Base+0x19aca2c>:
    1e93a2c:       6b0f005f        cmp     w2, w15
    1e93a30:       1a8f9045        csel    w5, w2, w15, ls // ls = plast
    1e93a34:       6b0f019f        cmp     w12, w15
    1e93a38:       1a8f918c        csel    w12, w12, w15, ls       // ls = plast
    1e93a3c:       34002427        cbz     w7, 1e93ec0 <create_extensions@@Base+0x19acec0>
    1e93a40:       a9b97bfd        stp     x29, x30, [sp, #-112]!
    1e93a44:       2518e3e7        ptrue   p7.b // <--
    1e93a48:       52800002        mov     w2, #0x0                        // #0
 ```
> 2518e3e7 decodes as ptrue p7.b: SVE predicate initialization

full coredump
```
Oct 12 14:52:13 cm3588 systemd-coredump[144675]: Process 144559 (.gunicorn-wrapp) of user 993 terminated abnormally with signal 4/ILL, processing...
Oct 12 14:52:13 cm3588 systemd[1]: Started Process Core Dump (PID 144675/UID 0).
Oct 12 14:52:13 cm3588 systemd[10060]: Started tmux child pane 144676 launched by process 10088.
Oct 12 14:52:13 cm3588 systemd-coredump[144678]: Removed old coredump core.\x2egunicorn-wrapp.993.51f0eddf267146ffb41ee853a7ec6023.8986.1791665596000000.zst.
Oct 12 14:52:36 cm3588 systemd[10060]: Started tmux child pane 144689 launched by process 10088.
Oct 12 14:52:43 cm3588 systemd[10060]: Started tmux child pane 144695 launched by process 10088.
Oct 12 14:52:47 cm3588 systemd-coredump[144678]: Process 144559 (.gunicorn-wrapp) of user 993 dumped core.
                                                 
                                                 Module libopenvino_hetero_plugin.so without build-id.
                                                 Module libopenvino_auto_plugin.so without build-id.
                                                 Module libhwloc.so.15 without build-id.
                                                 Module libtbbbind_2_5.so.3 without build-id.
                                                 Module libopenvino_ir_frontend.so.2640 without build-id.
                                                 Module libopenvino_intel_gpu_plugin.so without build-id.
                                                 Module libopenvino_arm_cpu_plugin.so without build-id.
                                                 Module libopenvino_auto_batch_plugin.so without build-id.
                                                 Module libtbbmalloc.so.2 without build-id.
                                                 Module libtbb.so.12 without build-id.
                                                 Module libopenvino.so.2640 without build-id.
                                                 Module libopenvino_onnx_frontend.so.2640 without build-id.
                                                 Module _imagingmath.cpython-314-aarch64-linux-gnu.so without build-id.
                                                 Module speedups.cpython-314-aarch64-linux-gnu.so without build-id.
                                                 Module url_parser.cpython-314-aarch64-linux-gnu.so without build-id.
                                                 Module parser.cpython-314-aarch64-linux-gnu.so without build-id.
                                                 Module loop.cpython-314-aarch64-linux-gnu.so without build-id.
                                                 Module tokenizers.abi3.so without build-id.
                                                 Module libgraphite2.so.3 without build-id.
                                                 Module libexpat.so.1 without build-id.
                                                 Module liblcms2.so.2 without build-id.
                                                 Module libv4lconvert.so.0 without build-id.
                                                 Module libzimg.so.2 without build-id.
                                                 Module libvidstab.so.1.2 without build-id.
                                                 Module libass.so.9 without build-id.
                                                 Module libfribidi.so.0 without build-id.
                                                 Module libharfbuzz.so.0 without build-id.
                                                 Module libcjson.so.1 without build-id.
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
                                                 Module libv4l2.so.0 without build-id.
                                                 Module libasound.so.2 without build-id.
                                                 Module libavfilter.so.11 without build-id.
                                                 Module libdrm.so.2 without build-id.
                                                 Module libva-drm.so.2 without build-id.
                                                 Module libssh.so.4 without build-id.
                                                 Module libsrt.so.1.5 without build-id.
                                                 Module librist.so.4 without build-id.
                                                 Module libgnutls.so.30 without build-id.
                                                 Module libgmp.so.10 without build-id.
                                                 Module libbluray.so.3 without build-id.
                                                 Module libopenmpt.so.0 without build-id.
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
                                                 Module libvpx.so.12 without build-id.
                                                 Module libswresample.so.6 without build-id.
                                                 Module libvulkan.so without build-id.
                                                 Module libgflags.so.2.3 without build-id.
                                                 Module liborc-0.4.so.0 without build-id.
                                                 Module libpcre2-8.so.0 without build-id.
                                                 Module libunwind.so.8 without build-id.
                                                 Module libaec.so.0 without build-id.
                                                 Module libsz.so.2 without build-id.
                                                 Module libopenblas.so.0 without build-id.
                                                 Module libOpenCL.so.1 without build-id.
                                                 Module libOpenEXR-3_5.so.34 without build-id.
                                                 Module libjxl_threads.so.0.12 without build-id.
                                                 Module libjxl.so.0.12 without build-id.
                                                 Module libpng16.so.16 without build-id.
                                                 Module libwebpdemux.so.2 without build-id.
                                                 Module libwebpmux.so.3 without build-id.
                                                 Module libavdevice.so.62 without build-id.
                                                 Module libswscale.so.9 without build-id.
                                                 Module libavutil.so.60 without build-id.
                                                 Module libavformat.so.62 without build-id.
                                                 Module libavcodec.so.62 without build-id.
                                                 Module libglog.so.2 without build-id.
                                                 Module libhdf5.so.310 without build-id.
                                                 Module libopencv_core.so.413 without build-id.
                                                 Module libopencv_imgproc.so.413 without build-id.
                                                 Module libopencv_flann.so.413 without build-id.
                                                 Module libopencv_features2d.so.413 without build-id.
                                                 Module libopencv_calib3d.so.413 without build-id.
                                                 Module libopencv_dnn.so.413 without build-id.
                                                 Module libopencv_video.so.413 without build-id.
                                                 Module libopencv_imgcodecs.so.413 without build-id.
                                                 Module libopencv_videoio.so.413 without build-id.
                                                 Module libopencv_highgui.so.413 without build-id.
                                                 Module libopencv_ml.so.413 without build-id.
                                                 Module libopencv_text.so.413 without build-id.
                                                 Module libopencv_plot.so.413 without build-id.
                                                 Module libopencv_tracking.so.413 without build-id.
                                                 Module libopencv_ximgproc.so.413 without build-id.
                                                 Module libopencv_optflow.so.413 without build-id.
                                                 Module libopencv_shape.so.413 without build-id.
                                                 Module libopencv_xfeatures2d.so.413 without build-id.
                                                 Module libopencv_objdetect.so.413 without build-id.
                                                 Module libopencv_photo.so.413 without build-id.
                                                 Module libopencv_phase_unwrapping.so.413 without build-id.
                                                 Module libopencv_quality.so.413 without build-id.
                                                 Module libopencv_stereo.so.413 without build-id.
                                                 Module libopencv_stitching.so.413 without build-id.
                                                 Module libopencv_sfm.so.413 without build-id.
                                                 Module libopencv_gapi.so.413 without build-id.
                                                 Module libopencv_face.so.413 without build-id.
                                                 Module libopencv_ccalib.so.413 without build-id.
                                                 Module libopencv_bioinspired.so.413 without build-id.
                                                 Module libopencv_bgsegm.so.413 without build-id.
                                                 Module libopencv_aruco.so.413 without build-id.
                                                 Module libopencv_wechat_qrcode.so.413 without build-id.
                                                 Module libopencv_structured_light.so.413 without build-id.
                                                 Module libopencv_rgbd.so.413 without build-id.
                                                 Module libopencv_rapid.so.413 without build-id.
                                                 Module libopencv_mcc.so.413 without build-id.
                                                 Module libopencv_saliency.so.413 without build-id.
                                                 Module libopencv_line_descriptor.so.413 without build-id.
                                                 Module libopencv_img_hash.so.413 without build-id.
                                                 Module libopencv_hfs.so.413 without build-id.
                                                 Module libopencv_fuzzy.so.413 without build-id.
                                                 Module libopencv_dnn_superres.so.413 without build-id.
                                                 Module libopencv_alphamat.so.413 without build-id.
                                                 Module libopencv_xphoto.so.413 without build-id.
                                                 Module libopencv_surface_matching.so.413 without build-id.
                                                 Module libopencv_signal.so.413 without build-id.
                                                 Module libopencv_reg.so.413 without build-id.
                                                 Module libopencv_intensity_transform.so.413 without build-id.
                                                 Module libopencv_hdf.so.413 without build-id.
                                                 Module cv2.cpython-314-aarch64-linux-gnu.so without build-id.
                                                 Module libyaml-0.so.2 without build-id.
                                                 Module _yaml.cpython-314-aarch64-linux-gnu.so without build-id.
                                                 Module libXdmcp.so.6 without build-id.
                                                 Module libXau.so.6 without build-id.
                                                 Module libsharpyuv.so.0 without build-id.
                                                 Module libwebp.so.7 without build-id.
                                                 Module libLerc.so.4 without build-id.
                                                 Module libdeflate.so.0 without build-id.
                                                 Module libxcb.so.1 without build-id.
                                                 Module libimagequant.so.0.4 without build-id.
                                                 Module libopenjp2.so.7 without build-id.
                                                 Module libjpeg.so.62 without build-id.
                                                 Module libtiff.so.6 without build-id.
                                                 Module _imaging.cpython-314-aarch64-linux-gnu.so without build-id.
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
                                                 Module libabsl_hash.so.2608.0.0 without build-id.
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
                                                 Module libabsl_log_internal_message.so.2608.0.0 without build-id.
                                                 Module libabsl_log_internal_conditions.so.2608.0.0 without build-id.
                                                 Module libabsl_log_internal_check_op.so.2608.0.0 without build-id.
                                                 Module libabsl_statusor.so.2608.0.0 without build-id.
                                                 Module libabsl_log_initialize.so.2608.0.0 without build-id.
                                                 Module libabsl_die_if_null.so.2608.0.0 without build-id.
                                                 Module orjson.cpython-314-aarch64-linux-gnu.so without build-id.
                                                 Module _umath_linalg.cpython-314-aarch64-linux-gnu.so without build-id.
                                                 Module libffi.so.8 without build-id.
                                                 Module libgomp.so.1 without build-id.
                                                 Module libgfortran.so.5 without build-id.
                                                 Module libstdc++.so.6 without build-id.
                                                 Module libblas.so.3 without build-id.
                                                 Module _multiarray_umath.cpython-314-aarch64-linux-gnu.so without build-id.
                                                 Module _rust_notify.cpython-314-aarch64-linux-gnu.so without build-id.
                                                 Module libmpdec.so.4 without build-id.
                                                 Module _pydantic_core.cpython-314-aarch64-linux-gnu.so without build-id.
                                                 Module libzstd.so.1 without build-id.
                                                 Module liblzma.so.5 without build-id.
                                                 Module libbz2.so.1 without build-id.
                                                 Module libz.so.1 without build-id.
                                                 Module libgcc_s.so.1 without build-id.
                                                 Stack trace of thread 144650:
                                                 #0  0x0000e3a1e2fb3a44 n/a (libopenvino_arm_cpu_plugin.so + 0x1e93a44)
                                                 #1  0x0000e3a1e30728bc n/a (libopenvino_arm_cpu_plugin.so + 0x1f528bc)
                                                 #2  0x0000e3a1e2eee6b0 n/a (libopenvino_arm_cpu_plugin.so + 0x1dce6b0)
                                                 #3  0x0000e3a1e18cce40 n/a (libopenvino_arm_cpu_plugin.so + 0x7ace40)
                                                 #4  0x0000e3a1e18cd84c n/a (libopenvino_arm_cpu_plugin.so + 0x7ad84c)
                                                 #5  0x0000e3a1f030733c _ZN3tbb6detail2r117thread_dispatcher7processERN3rml3jobE (libtbb.so.12 + 0x2733c)
                                                 #6  0x0000e3a1f02ff378 _ZN3tbb6detail2r13rml14private_worker14thread_routineEPv (libtbb.so.12 + 0x1f378)
                                                 #7  0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #8  0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144648:
                                                 #0  0x0000e3a1e2fb3a44 n/a (libopenvino_arm_cpu_plugin.so + 0x1e93a44)
                                                 #1  0x0000e3a1e30728bc n/a (libopenvino_arm_cpu_plugin.so + 0x1f528bc)
                                                 #2  0x0000e3a1e2eee6b0 n/a (libopenvino_arm_cpu_plugin.so + 0x1dce6b0)
                                                 #3  0x0000e3a1e18cce40 n/a (libopenvino_arm_cpu_plugin.so + 0x7ace40)
                                                 #4  0x0000e3a1e18cd84c n/a (libopenvino_arm_cpu_plugin.so + 0x7ad84c)
                                                 #5  0x0000e3a1f030733c _ZN3tbb6detail2r117thread_dispatcher7processERN3rml3jobE (libtbb.so.12 + 0x2733c)
                                                 #6  0x0000e3a1f02ff378 _ZN3tbb6detail2r13rml14private_worker14thread_routineEPv (libtbb.so.12 + 0x1f378)
                                                 #7  0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #8  0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144670:
                                                 #0  0x0000e3a20c205d78 _ZNK2cv21resizeGeneric_InvokerINS_13HResizeLinearIhisLi2048ENS_21HResizeLinearVecU8_X4EEENS_13VResizeLinearVec_32s8uEEEEclERKNS_5RangeE (libopencv_imgproc.so.413 + 0x285d78)
                                                 #1  0x0000e3a20bdd7aa8 _ZN2cvL17parallel_for_implERKNS_5RangeERKNS_16ParallelLoopBodyEd._omp_fn.0 (libopencv_core.so.413 + 0x267aa8)
                                                 #2  0x0000e3a22793ef74 gomp_thread_start (libgomp.so.1 + 0x1ef74)
                                                 #3  0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #4  0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144652:
                                                 #0  0x0000e3a1e2fb3a44 n/a (libopenvino_arm_cpu_plugin.so + 0x1e93a44)
                                                 #1  0x0000e3a1e30728bc n/a (libopenvino_arm_cpu_plugin.so + 0x1f528bc)
                                                 #2  0x0000e3a1e2eee6b0 n/a (libopenvino_arm_cpu_plugin.so + 0x1dce6b0)
                                                 #3  0x0000e3a1e18cce40 n/a (libopenvino_arm_cpu_plugin.so + 0x7ace40)
                                                 #4  0x0000e3a1e18cd84c n/a (libopenvino_arm_cpu_plugin.so + 0x7ad84c)
                                                 #5  0x0000e3a1f030733c _ZN3tbb6detail2r117thread_dispatcher7processERN3rml3jobE (libtbb.so.12 + 0x2733c)
                                                 #6  0x0000e3a1f02ff378 _ZN3tbb6detail2r13rml14private_worker14thread_routineEPv (libtbb.so.12 + 0x1f378)
                                                 #7  0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #8  0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144651:
                                                 #0  0x0000e3a1e2fb3a44 n/a (libopenvino_arm_cpu_plugin.so + 0x1e93a44)
                                                 #1  0x0000e3a1e30728bc n/a (libopenvino_arm_cpu_plugin.so + 0x1f528bc)
                                                 #2  0x0000e3a1e2eee6b0 n/a (libopenvino_arm_cpu_plugin.so + 0x1dce6b0)
                                                 #3  0x0000e3a1e18cce40 n/a (libopenvino_arm_cpu_plugin.so + 0x7ace40)
                                                 #4  0x0000e3a1e18cd84c n/a (libopenvino_arm_cpu_plugin.so + 0x7ad84c)
                                                 #5  0x0000e3a1f030733c _ZN3tbb6detail2r117thread_dispatcher7processERN3rml3jobE (libtbb.so.12 + 0x2733c)
                                                 #6  0x0000e3a1f02ff378 _ZN3tbb6detail2r13rml14private_worker14thread_routineEPv (libtbb.so.12 + 0x1f378)
                                                 #7  0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #8  0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144649:
                                                 #0  0x0000e3a1e2fb3a44 n/a (libopenvino_arm_cpu_plugin.so + 0x1e93a44)
                                                 #1  0x0000e3a1e30728bc n/a (libopenvino_arm_cpu_plugin.so + 0x1f528bc)
                                                 #2  0x0000e3a1e2eee6b0 n/a (libopenvino_arm_cpu_plugin.so + 0x1dce6b0)
                                                 #3  0x0000e3a1e18cce40 n/a (libopenvino_arm_cpu_plugin.so + 0x7ace40)
                                                 #4  0x0000e3a1e18cd84c n/a (libopenvino_arm_cpu_plugin.so + 0x7ad84c)
                                                 #5  0x0000e3a1f030733c _ZN3tbb6detail2r117thread_dispatcher7processERN3rml3jobE (libtbb.so.12 + 0x2733c)
                                                 #6  0x0000e3a1f02ff378 _ZN3tbb6detail2r13rml14private_worker14thread_routineEPv (libtbb.so.12 + 0x1f378)
                                                 #7  0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #8  0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144647:
                                                 #0  0x0000e3a1e2fb3a44 n/a (libopenvino_arm_cpu_plugin.so + 0x1e93a44)
                                                 #1  0x0000e3a1e30728bc n/a (libopenvino_arm_cpu_plugin.so + 0x1f528bc)
                                                 #2  0x0000e3a1e2eee6b0 n/a (libopenvino_arm_cpu_plugin.so + 0x1dce6b0)
                                                 #3  0x0000e3a1e18cce40 n/a (libopenvino_arm_cpu_plugin.so + 0x7ace40)
                                                 #4  0x0000e3a1e18cd84c n/a (libopenvino_arm_cpu_plugin.so + 0x7ad84c)
                                                 #5  0x0000e3a1f030733c _ZN3tbb6detail2r117thread_dispatcher7processERN3rml3jobE (libtbb.so.12 + 0x2733c)
                                                 #6  0x0000e3a1f02ff378 _ZN3tbb6detail2r13rml14private_worker14thread_routineEPv (libtbb.so.12 + 0x1f378)
                                                 #7  0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #8  0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144669:
                                                 #0  0x0000e3a22cb342e4 syscall (libc.so.6 + 0x1042e4)
                                                 #1  0x0000e3a227941f5c gomp_team_barrier_wait_end (libgomp.so.1 + 0x21f5c)
                                                 #2  0x0000e3a22793ef7c gomp_thread_start (libgomp.so.1 + 0x1ef7c)
                                                 #3  0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #4  0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144637:
                                                 #0  0x0000e3a1e2fb3a44 n/a (libopenvino_arm_cpu_plugin.so + 0x1e93a44)
                                                 #1  0x0000e3a1e30728bc n/a (libopenvino_arm_cpu_plugin.so + 0x1f528bc)
                                                 #2  0x0000e3a1e2eee6b0 n/a (libopenvino_arm_cpu_plugin.so + 0x1dce6b0)
                                                 #3  0x0000e3a1e18cce40 n/a (libopenvino_arm_cpu_plugin.so + 0x7ace40)
                                                 #4  0x0000e3a1e18cd84c n/a (libopenvino_arm_cpu_plugin.so + 0x7ad84c)
                                                 #5  0x0000e3a1f0303d20 _ZN3tbb6detail2r115task_dispatcher18local_wait_for_allILb0ENS1_15external_waiterEEEPNS0_2d14taskES7_RT0_.constprop.0.isra.0 (libtbb.so.12 + 0x23d20)
                                                 #6  0x0000e3a1f030482c _ZN3tbb6detail2r116execute_and_waitERNS0_2d14taskERNS2_18task_group_contextERNS2_12wait_contextES6_ (libtbb.so.12 + 0x2482c)
                                                 #7  0x0000e3a1e18d4f14 n/a (libopenvino_arm_cpu_plugin.so + 0x7b4f14)
                                                 #8  0x0000e3a1e2f110c4 n/a (libopenvino_arm_cpu_plugin.so + 0x1df10c4)
                                                 #9  0x0000e3a1e2ebed08 n/a (libopenvino_arm_cpu_plugin.so + 0x1d9ed08)
                                                 #10 0x0000e3a1e2d05ddc n/a (libopenvino_arm_cpu_plugin.so + 0x1be5ddc)
                                                 #11 0x0000e3a1e2a9051c n/a (libopenvino_arm_cpu_plugin.so + 0x197051c)
                                                 #12 0x0000e3a1e1806698 n/a (libopenvino_arm_cpu_plugin.so + 0x6e6698)
                                                 #13 0x0000e3a1e16a974c n/a (libopenvino_arm_cpu_plugin.so + 0x58974c)
                                                 #14 0x0000e3a1e16a9cdc n/a (libopenvino_arm_cpu_plugin.so + 0x589cdc)
                                                 #15 0x0000e3a1e16dcf38 n/a (libopenvino_arm_cpu_plugin.so + 0x5bcf38)
                                                 #16 0x0000e3a1e87b3528 n/a (libopenvino.so.2640 + 0x7a3528)
                                                 #17 0x0000e3a1e87dd29c n/a (libopenvino.so.2640 + 0x7cd29c)
                                                 #18 0x0000e3a1f02f80dc _ZN3tbb6detail2r115task_arena_impl7executeERNS0_2d115task_arena_baseERNS3_13delegate_baseE (libtbb.so.12 + 0x180dc)
                                                 #19 0x0000e3a1e87e4dec _ZN2ov9threading18CPUStreamsExecutor7executeESt8functionIFvvEE (libopenvino.so.2640 + 0x7d4dec)
                                                 #20 0x0000e3a1e87a91bc n/a (libopenvino.so.2640 + 0x7991bc)
                                                 #21 0x0000e3a1e87ad60c _ZN2ov18IAsyncInferRequest15run_first_stageEN9__gnu_cxx17__normal_iteratorIPSt4pairISt10shared_ptrINS_9threading13ITaskExecutorEESt8functionIFvvEEESt6vectorISB_SaISB_EEEESG_S7_ (libopenvino.so.2640 + 0x79d60c)
                                                 #22 0x0000e3a1e87aebd8 _ZN2ov18IAsyncInferRequest5inferEv (libopenvino.so.2640 + 0x79ebd8)
                                                 #23 0x0000e3a1e8773764 _ZN2ov12InferRequest5inferEv (libopenvino.so.2640 + 0x763764)
                                                 #24 0x0000e3a1f03a7018 _ZN11onnxruntime11openvino_ep12BasicBackend5InferEP16OrtKernelContext (libonnxruntime_providers_openvino.so + 0x57018)
                                                 #25 0x0000e3a1f03b2ca0 _ZNSt17_Function_handlerIFN11onnxruntime6common6StatusEPvPK6OrtApiP16OrtKernelContextEZNS0_11openvino_ep25OpenVINOExecutionProvider7CompileERKSt6vectorINS0_18IExecutionProvider17FusedNodeAndGraphESaISE_EERSC_INS0_15NodeComputeInfoESaISJ_EEEUlS3_S6_S8_E_E9_M_invokeERKSt9_Any_dataOS3_OS6_OS8_ (libonnxruntime_pybind11_state.so + 0x62ca0)
                                                 #26 0x0000e3a2167395fc _ZNK11onnxruntime14FunctionKernel7ComputeEPNS_15OpKernelContextE (onnxruntime_pybind11_state.so + 0xc095fc)
                                                 #27 0x0000e3a2167f4090 _ZN11onnxruntime13ExecuteKernelERNS_22StreamExecutionContextEmmRKbRNS_12SessionScopeE (onnxruntime_pybind11_state.so + 0xcc4090)
                                                 #28 0x0000e3a2167e74c8 _ZN11onnxruntime16LaunchKernelStep7ExecuteERNS_22StreamExecutionContextEmRNS_12SessionScopeERKbRb (onnxruntime_pybind11_state.so + 0xcb74c8)
                                                 #29 0x0000e3a2167f370c _ZN11onnxruntime8RunSinceEmRNS_22StreamExecutionContextEmRNS_12SessionScopeERKbm (onnxruntime_pybind11_state.so + 0xcc370c)
                                                 #30 0x0000e3a2167f5604 _ZN11onnxruntime14ExecuteThePlanERKNS_12SessionStateEN3gsl4spanIKiLm18446744073709551615EEENS4_IK8OrtValueLm18446744073709551615EEES6_RSt6vectorIS7_SaIS7_EERKSt13unordered_mapImSt8functionIFNS_6common6StatusERKNS_11TensorShapeERK9OrtDeviceRS7_RbEESt4hashImESt8equal_toImESaISt4pairIKmSR_EEERKNS_7logging6LoggerEPKNS_22DeviceStreamCollectionERKbbbPNS_9profiling8ProfilerE.isra.0 (onnxruntime_pybind11_state.so + 0xcc5604)
                                                 #31 0x0000e3a2167ca954 _ZN11onnxruntime5utilsL16ExecuteGraphImplERKNS_12SessionStateERKNS_19FeedsFetchesManagerEN3gsl4spanIK8OrtValueLm18446744073709551615EEERSt6vectorIS9_SaIS9_EERKSt13unordered_mapImSt8functionIFNS_6common6StatusERKNS_11TensorShapeERK9OrtDeviceRS9_RbEESt4hashImESt8equal_toImESaISt4pairIKmST_EEE13ExecutionModeRKbRKNS_7logging6LoggerEPNS_22DeviceStreamCollectionEbPNS_6StreamEPNS_9profiling8ProfilerE.isra.0 (onnxruntime_pybind11_state.so + 0xc9a954)
                                                 #32 0x0000e3a215db7188 _ZN11onnxruntime16InferenceSession7RunImplERK13OrtRunOptionsN3gsl4spanIKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEELm18446744073709551615EEENS5_IK8OrtValueLm18446744073709551615EEESD_PSt6vectorISE_SaISE_EEPKSH_I9OrtDeviceSaISL_EEi.localalias (onnxruntime_pybind11_state.so + 0x287188)
                                                 #33 0x0000e3a215db9068 _ZN11onnxruntime16InferenceSession3RunERK13OrtRunOptionsRKSt13unordered_mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE8OrtValueSt4hashISA_ESt8equal_toISA_ESaISt4pairIKSA_SB_EEEN3gsl4spanISH_Lm18446744073709551615EEEPSt6vectorISB_SaISB_EE (onnxruntime_pybind11_state.so + 0x289068)
                                                 #34 0x0000e3a215cc526c _ZZN11onnxruntime6python16addObjectMethodsERN8pybind117module_ESt8functionIFvPNS_16InferenceSessionERKSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaISD_EERKSt13unordered_mapISD_SI_ISD_SD_St4hashISD_ESt8equal_toISD_ESaISt4pairIKSD_SD_EEESK_SM_SaISN_ISO_SR_EEEEEENKUlPNS0_18PyInferenceSessionESH_RKSt3mapISD_KNS1_6objectESt4lessISD_ESaISN_ISO_S13_EEEP13OrtRunOptionsE_clES10_SH_S1A_S1C_.isra.0 (onnxruntime_pybind11_state.so + 0x19526c)
                                                 #35 0x0000e3a215d0e1b4 _ZZN8pybind1112cpp_function10initializeIZN11onnxruntime6python16addObjectMethodsERNS_7module_ESt8functionIFvPNS2_16InferenceSessionERKSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaISF_EERKSt13unordered_mapISF_SK_ISF_SF_St4hashISF_ESt8equal_toISF_ESaISt4pairIKSF_SF_EEESM_SO_SaISP_ISQ_ST_EEEEEEUlPNS3_18PyInferenceSessionESJ_RKSt3mapISF_KNS_6objectESt4lessISF_ESaISP_ISQ_S15_EEEP13OrtRunOptionsE_NS_4listEJS12_SJ_S1C_S1E_EJNS_4nameENS_9is_methodENS_7siblingEEEEvOT_PFT0_DpT1_EDpRKT2_ENUlRNS_6detail13function_callEE_4_FUNES1X_.lto_priv.0 (onnxruntime_pybind11_state.so + 0x1de1b4)
                                                 #36 0x0000e3a215c0c954 _ZN8pybind1112cpp_function10dispatcherEP7_objectPKS2_mS2_ (onnxruntime_pybind11_state.so + 0xdc954)
                                                 #37 0x0000e3a22ce6dd70 _PyObject_VectorcallTstate.lto_priv.0 (libpython3.14.so.1.0 + 0x10dd70)
                                                 #38 0x0000e3a22d0442d4 _PyEval_EvalFrameDefault (libpython3.14.so.1.0 + 0x2e42d4)
                                                 #39 0x0000e3a22d051cd0 _PyEval_Vector (libpython3.14.so.1.0 + 0x2f1cd0)
                                                 #40 0x0000e3a22ce748e8 method_vectorcall.lto_priv.0 (libpython3.14.so.1.0 + 0x1148e8)
                                                 #41 0x0000e3a22ce6facc _PyObject_Call (libpython3.14.so.1.0 + 0x10facc)
                                                 #42 0x0000e3a22d0457ec _PyEval_EvalFrameDefault (libpython3.14.so.1.0 + 0x2e57ec)
                                                 #43 0x0000e3a22d051cd0 _PyEval_Vector (libpython3.14.so.1.0 + 0x2f1cd0)
                                                 #44 0x0000e3a22ce748e8 method_vectorcall.lto_priv.0 (libpython3.14.so.1.0 + 0x1148e8)
                                                 #45 0x0000e3a22ce6facc _PyObject_Call (libpython3.14.so.1.0 + 0x10facc)
                                                 #46 0x0000e3a22d1ec594 partial_call.lto_priv.0 (libpython3.14.so.1.0 + 0x48c594)
                                                 #47 0x0000e3a22ce6db2c _PyObject_MakeTpCall (libpython3.14.so.1.0 + 0x10db2c)
                                                 #48 0x0000e3a22ce6dd70 _PyObject_VectorcallTstate.lto_priv.0 (libpython3.14.so.1.0 + 0x10dd70)
                                                 #49 0x0000e3a22d0442d4 _PyEval_EvalFrameDefault (libpython3.14.so.1.0 + 0x2e42d4)
                                                 #50 0x0000e3a22d051cd0 _PyEval_Vector (libpython3.14.so.1.0 + 0x2f1cd0)
                                                 #51 0x0000e3a22ce74960 method_vectorcall.lto_priv.0 (libpython3.14.so.1.0 + 0x114960)
                                                 #52 0x0000e3a22d07a650 context_run.lto_priv.0 (libpython3.14.so.1.0 + 0x31a650)
                                                 #53 0x0000e3a22d0467a8 _PyEval_EvalFrameDefault (libpython3.14.so.1.0 + 0x2e67a8)
                                                 #54 0x0000e3a22d051cd0 _PyEval_Vector (libpython3.14.so.1.0 + 0x2f1cd0)
                                                 #55 0x0000e3a22ce74960 method_vectorcall.lto_priv.0 (libpython3.14.so.1.0 + 0x114960)
                                                 #56 0x0000e3a22d1dc678 thread_run (libpython3.14.so.1.0 + 0x47c678)
                                                 #57 0x0000e3a22d1225e4 pythread_wrapper (libpython3.14.so.1.0 + 0x3c25e4)
                                                 #58 0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #59 0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144639:
                                                 #0  0x0000e3a22cacd6a8 __syscall_cancel_arch (libc.so.6 + 0x9d6a8)
                                                 #1  0x0000e3a22cabfd74 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x8fd74)
                                                 #2  0x0000e3a22cac2db0 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x92db0)
                                                 #3  0x0000e3a216968e0c _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEi (onnxruntime_pybind11_state.so + 0xe38e0c)
                                                 #4  0x0000e3a2169691f8 _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEiPN5Eigen19ThreadPoolInterfaceE (onnxruntime_pybind11_state.so + 0xe391f8)
                                                 #5  0x0000e3a216972278 _ZN11onnxruntime12_GLOBAL__N_111PosixThread10ThreadMainEPv (onnxruntime_pybind11_state.so + 0xe42278)
                                                 #6  0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #7  0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144559:
                                                 #0  0x0000e3a22cacd6ac __syscall_cancel_arch (libc.so.6 + 0x9d6ac)
                                                 #1  0x0000e3a22cb36d5c epoll_pwait (libc.so.6 + 0x106d5c)
                                                 #2  0x0000e3a201c98d78 uv__io_poll (libuv.so.1 + 0x28d78)
                                                 #3  0x0000e3a201c83d20 uv_run (libuv.so.1 + 0x13d20)
                                                 #4  0x0000e3a1f0f9472c __pyx_f_6uvloop_4loop_4Loop__Loop__run (loop.cpython-314-aarch64-linux-gnu.so + 0x6472c)
                                                 #5  0x0000e3a1f10077d8 __pyx_f_6uvloop_4loop_4Loop__run (loop.cpython-314-aarch64-linux-gnu.so + 0xd77d8)
                                                 #6  0x0000e3a1f1008604 __pyx_pw_6uvloop_4loop_4Loop_25run_forever (loop.cpython-314-aarch64-linux-gnu.so + 0xd8604)
                                                 #7  0x0000e3a22ce7467c PyObject_VectorcallMethod (libpython3.14.so.1.0 + 0x11467c)
                                                 #8  0x0000e3a1f101e4dc __pyx_pf_6uvloop_4loop_4Loop_45run_until_complete (loop.cpython-314-aarch64-linux-gnu.so + 0xee4dc)
                                                 #9  0x0000e3a1f1008604 __pyx_pw_6uvloop_4loop_4Loop_25run_forever (loop.cpython-314-aarch64-linux-gnu.so + 0xd8604)
                                                 #10 0x0000e3a22ce6dd70 _PyObject_VectorcallTstate.lto_priv.0 (libpython3.14.so.1.0 + 0x10dd70)
                                                 #11 0x0000e3a22d0442d4 _PyEval_EvalFrameDefault (libpython3.14.so.1.0 + 0x2e42d4)
                                                 #12 0x0000e3a22d052474 _PyEval_Vector.constprop.0 (libpython3.14.so.1.0 + 0x2f2474)
                                                 #13 0x0000e3a22d03c7e4 PyEval_EvalCode (libpython3.14.so.1.0 + 0x2dc7e4)
                                                 #14 0x0000e3a22d0f8b84 run_mod.lto_priv.0 (libpython3.14.so.1.0 + 0x398b84)
                                                 #15 0x0000e3a22d0f2d00 _PyRun_SimpleFile (libpython3.14.so.1.0 + 0x392d00)
                                                 #16 0x0000e3a22d0f3380 _PyRun_AnyFile (libpython3.14.so.1.0 + 0x393380)
                                                 #17 0x0000e3a22d1391cc Py_RunMain (libpython3.14.so.1.0 + 0x3d91cc)
                                                 #18 0x0000e3a22d139834 Py_BytesMain (libpython3.14.so.1.0 + 0x3d9834)
                                                 #19 0x0000e3a22ca56fb4 __libc_start_call_main (libc.so.6 + 0x26fb4)
                                                 #20 0x0000e3a22ca570f8 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x270f8)
                                                 #21 0x0000b6aee2d30a70 _start (python3.14 + 0xa70)
                                                 
                                                 Stack trace of thread 144641:
                                                 #0  0x0000e3a22cacd6a8 __syscall_cancel_arch (libc.so.6 + 0x9d6a8)
                                                 #1  0x0000e3a22cabfd74 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x8fd74)
                                                 #2  0x0000e3a22cac2db0 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x92db0)
                                                 #3  0x0000e3a216968e0c _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEi (onnxruntime_pybind11_state.so + 0xe38e0c)
                                                 #4  0x0000e3a216968e0c _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEiPN5Eigen19ThreadPoolInterfaceE (onnxruntime_pybind11_state.so + 0xe391f8)
                                                 #5  0x0000e3a216972278 _ZN11onnxruntime12_GLOBAL__N_111PosixThread10ThreadMainEPv (onnxruntime_pybind11_state.so + 0xe42278)
                                                 #6  0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #7  0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144657:
                                                 #0  0x0000e3a22cacd6a8 __syscall_cancel_arch (libc.so.6 + 0x9d6a8)
                                                 #1  0x0000e3a22cabfd74 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x8fd74)
                                                 #2  0x0000e3a22cac2db0 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x92db0)
                                                 #3  0x0000e3a216968e0c _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEi (onnxruntime_pybind11_state.so + 0xe38e0c)
                                                 #4  0x0000e3a2169691f8 _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEiPN5Eigen19ThreadPoolInterfaceE (onnxruntime_pybind11_state.so + 0xe391f8)
                                                 #5  0x0000e3a216972278 _ZN11onnxruntime12_GLOBAL__N_111PosixThread10ThreadMainEPv (onnxruntime_pybind11_state.so + 0xe42278)
                                                 #6  0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #7  0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144581:
                                                 #0  0x0000e3a22cacd6a8 __syscall_cancel_arch (libc.so.6 + 0x9d6a8)
                                                 #1  0x0000e3a22cabfd74 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x8fd74)
                                                 #2  0x0000e3a22cac2db0 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x92db0)
                                                 #3  0x0000e3a22d0d9ed4 _PyParkingLot_Park (libpython3.14.so.1.0 + 0x379ed4)
                                                 #4  0x0000e3a22d0ce54c _PyMutex_LockTimed (libpython3.14.so.1.0 + 0x36e54c)
                                                 #5  0x0000e3a22d1dec5c lock_PyThread_acquire_lock.lto_priv.0 (libpython3.14.so.1.0 + 0x47ec5c)
                                                 #6  0x0000e3a22ce86ff0 method_vectorcall_VARARGS_KEYWORDS.lto_priv.0 (libpython3.14.so.1.0 + 0x126ff0)
                                                 #7  0x0000e3a22ce6e35c PyObject_Vectorcall.constprop.1 (libpython3.14.so.1.0 + 0x10e35c)
                                                 #8  0x0000e3a22d0462f8 _PyEval_EvalFrameDefault (libpython3.14.so.1.0 + 0x2e62f8)
                                                 #9  0x0000e3a22d045068 _PyEval_EvalFrameDefault (libpython3.14.so.1.0 + 0x2e5068)
                                                 #10 0x0000e3a22ce74960 method_vectorcall.lto_priv.0 (libpython3.14.so.1.0 + 0x114960)
                                                 #11 0x0000e3a22d07a650 context_run.lto_priv.0 (libpython3.14.so.1.0 + 0x114960)
                                                 #12 0x0000e3a22ce6dd70 _PyObject_VectorcallTstate.lto_priv.0 (libpython3.14.so.1.0 + 0x10dd70)
                                                 #13 0x0000e3a22d0442d4 _PyEval_EvalFrameDefault (libpython3.14.so.1.0 + 0x2e42d4)
                                                 #14 0x0000e3a22d051cd0 _PyEval_Vector (libpython3.14.so.1.0 + 0x2f1cd0)
                                                 #15 0x0000e3a22ce74960 method_vectorcall.lto_priv.0 (libpython3.14.so.1.0 + 0x114960)
                                                 #16 0x0000e3a22d1dc678 thread_run (libpython3.14.so.1.0 + 0x47c678)
                                                 #17 0x0000e3a22d1225e4 pythread_wrapper (libpython3.14.so.1.0 + 0x3c25e4)
                                                 #18 0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #19 0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144659:
                                                 #0  0x0000e3a22cacd6a8 __syscall_cancel_arch (libc.so.6 + 0x9d6a8)
                                                 #1  0x0000e3a22cacd6a8 __syscall_cancel_arch (libc.so.6 + 0x9d6a8)
                                                 #2  0x0000e3a22cac2db0 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x92db0)
                                                 #3  0x0000e3a216968e0c _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEi (onnxruntime_pybind11_state.so + 0xe38e0c)
                                                 #4  0x0000e3a2169691f8 _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEiPN5Eigen19ThreadPoolInterfaceE (onnxruntime_pybind11_state.so + 0xe391f8)
                                                 #5  0x0000e3a216972278 _ZN11onnxruntime12_GLOBAL__N_111PosixThread10ThreadMainEPv (onnxruntime_pybind11_state.so + 0xe42278)
                                                 #6  0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #7  0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144644:
                                                 #0  0x0000e3a22cacd6a8 __syscall_cancel_arch (libc.so.6 + 0x9d6a8)
                                                 #1  0x0000e3a22cabfd74 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x8fd74)
                                                 #2  0x0000e3a22cac2db0 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x92db0)
                                                 #3  0x0000e3a216968e0c _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEi (onnxruntime_pybind11_state.so + 0xe38e0c)
                                                 #4  0x0000e3a2169691f8 _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEiPN5Eigen19ThreadPoolInterfaceE (onnxruntime_pybind11_state.so + 0xe391f8)
                                                 #5  0x0000e3a216972278 _ZN11onnxruntime12_GLOBAL__N_111PosixThread10ThreadMainEPv (onnxruntime_pybind11_state.so + 0xe42278)
                                                 #6  0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #7  0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144643:
                                                 #0  0x0000e3a22cacd6a8 __syscall_cancel_arch (libc.so.6 + 0x9d6a8)
                                                 #1  0x0000e3a22cacd6a8 __syscall_cancel_arch (libc.so.6 + 0x9d6a8)
                                                 #2  0x0000e3a22cac2db0 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x92db0)
                                                 #3  0x0000e3a216968e0c _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEi (onnxruntime_pybind11_state.so + 0xe38e0c)
                                                 #4  0x0000e3a2169691f8 _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEiPN5Eigen19ThreadPoolInterfaceE (onnxruntime_pybind11_state.so + 0xe391f8)
                                                 #5  0x0000e3a216972278 _ZN11onnxruntime12_GLOBAL__N_111PosixThread10ThreadMainEPv (onnxruntime_pybind11_state.so + 0xe42278)
                                                 #6  0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #7  0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144672:
                                                 #0  0x0000e3a22cb342e4 syscall (libc.so.6 + 0x1042e4)
                                                 #1  0x0000e3a227941f5c gomp_team_barrier_wait_end (libgomp.so.1 + 0x21f5c)
                                                 #2  0x0000e3a22793ef7c gomp_thread_start (libgomp.so.1 + 0x1ef7c)
                                                 #3  0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #4  0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144638:
                                                 #0  0x0000e3a20c205d28 _ZNK2cv21resizeGeneric_InvokerINS_13HResizeLinearIhisLi2048ENS_21HResizeLinearVecU8_X4EEENS_13VResizeLinearVec_32s8uEEEEclERKNS_5RangeE (libopencv_imgproc.so.413 + 0x285d28)
                                                 #1  0x0000e3a20bdd7aa8 _ZN2cvL17parallel_for_implERKNS_5RangeERKNS_16ParallelLoopBodyEd._omp_fn.0 (libopencv_core.so.413 + 0x267aa8)
                                                 #2  0x0000e3a20bdd95fc _ZN2cv13parallel_for_ERKNS_5RangeERKNS_16ParallelLoopBodyEd (libopencv_core.so.413 + 0x2695fc)
                                                 #3  0x0000e3a20c206d94 _ZN2cvL14resizeGeneric_INS_13HResizeLinearIhisLi2048ENS_21HResizeLinearVecU8_X4EEENS_13VResizeLinearVec_32s8uEEEEEvRKNS_3MatERS9_PKiPKvSE_SG_iii (libopencv_imgproc.so.413 + 0x286d94)
                                                 #4  0x0000e3a20c20babc _ZN2cv6resizeERKNS_11_InputArrayERKNS_12_OutputArrayENS_5Size_IiEEddi (libopencv_imgproc.so.413 + 0x28babc)
                                                 #5  0x0000e3a212f3c628 _ZL18pyopencv_cv_resizeP7_objectS0_S0_ (cv2.cpython-314-aarch64-linux-gnu.so + 0x48c628)
                                                 #6  0x0000e3a22cf01054 cfunction_call.lto_priv.0 (libpython3.14.so.1.0 + 0x1a1054)
                                                 #7  0x0000e3a22ce6db2c _PyObject_MakeTpCall (libpython3.14.so.1.0 + 0x10db2c)
                                                 #8  0x0000e3a22d045068 _PyEval_EvalFrameDefault (libpython3.14.so.1.0 + 0x2e5068)
                                                 #9  0x0000e3a22d051cd0 _PyEval_Vector (libpython3.14.so.1.0 + 0x2f1cd0)
                                                 #10 0x0000e3a22d0457ec _PyEval_EvalFrameDefault (libpython3.14.so.1.0 + 0x2e57ec)
                                                 #11 0x0000e3a22d051cd0 _PyEval_Vector (libpython3.14.so.1.0 + 0x2f1cd0)
                                                 #12 0x0000e3a22ce748e8 method_vectorcall.lto_priv.0 (libpython3.14.so.1.0 + 0x1148e8)
                                                 #13 0x0000e3a22ce6facc _PyObject_Call (libpython3.14.so.1.0 + 0x10facc)
                                                 #14 0x0000e3a22ce748e8 method_vectorcall.lto_priv.0 (libpython3.14.so.1.0 + 0x1148e8)
                                                 #15 0x0000e3a22ce6facc _PyObject_Call (libpython3.14.so.1.0 + 0x10facc)
                                                 #16 0x0000e3a22d1ec594 partial_call.lto_priv.0 (libpython3.14.so.1.0 + 0x48c594)
                                                 #17 0x0000e3a22ce6db2c _PyObject_MakeTpCall (libpython3.14.so.1.0 + 0x10db2c)
                                                 #18 0x0000e3a22ce6dd70 _PyObject_VectorcallTstate.lto_priv.0 (libpython3.14.so.1.0 + 0x10dd70)
                                                 #19 0x0000e3a22d0442d4 _PyEval_EvalFrameDefault (libpython3.14.so.1.0 + 0x2e42d4)
                                                 #20 0x0000e3a22d051cd0 _PyEval_Vector (libpython3.14.so.1.0 + 0x2f1cd0)
                                                 #21 0x0000e3a22ce74960 method_vectorcall.lto_priv.0 (libpython3.14.so.1.0 + 0x114960)
                                                 #22 0x0000e3a22d07a650 context_run.lto_priv.0 (libpython3.14.so.1.0 + 0x31a650)
                                                 #23 0x0000e3a22d0467a8 _PyEval_EvalFrameDefault (libpython3.14.so.1.0 + 0x2e67a8)
                                                 #24 0x0000e3a22d051cd0 _PyEval_Vector (libpython3.14.so.1.0 + 0x2f1cd0)
                                                 #25 0x0000e3a22ce74960 method_vectorcall.lto_priv.0 (libpython3.14.so.1.0 + 0x114960)
                                                 #26 0x0000e3a22d1dc678 thread_run (libpython3.14.so.1.0 + 0x47c678)
                                                 #27 0x0000e3a22d1225e4 pythread_wrapper (libpython3.14.so.1.0 + 0x3c25e4)
                                                 #28 0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #29 0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144671:
                                                 #0  0x0000e3a22cacd6a8 __syscall_cancel_arch (libc.so.6 + 0x9d6a8)
                                                 #1  0x0000e3a22cabfd74 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x8fd74)
                                                 #2  0x0000e3a22cac2db0 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x92db0)
                                                 #3  0x0000e3a216968e0c _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEi (onnxruntime_pybind11_state.so + 0xe38e0c)
                                                 #4  0x0000e3a2169691f8 _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEiPN5Eigen19ThreadPoolInterfaceE (onnxruntime_pybind11_state.so + 0xe391f8)
                                                 #5  0x0000e3a216972278 _ZN11onnxruntime12_GLOBAL__N_111PosixThread10ThreadMainEPv (onnxruntime_pybind11_state.so + 0xe42278)
                                                 #6  0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #7  0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144646:
                                                 #0  0x0000e3a1e87dcd00 n/a (libopenvino.so.2640 + 0x7ccd00)
                                                 #1  0x0000e3a1f02fc9a8 _ZN3tbb6detail2r113observer_list25do_notify_entry_observersERPNS1_14observer_proxyEb (libtbb.so.12 + 0x1c9a8)
                                                 #2  0x0000e3a1f0306ce4 _ZN3tbb6detail2r117thread_dispatcher7processERN3rml3jobE (libtbb.so.12 + 0x26ce4)
                                                 #3  0x0000e3a1f02ff378 _ZN3tbb6detail2r13rml14private_worker14thread_routineEPv (libtbb.so.12 + 0x1f378)
                                                 #4  0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #5  0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144674:
                                                 #0  0x0000e3a22cb342e4 syscall (libc.so.6 + 0x1042e4)
                                                 #1  0x0000e3a227941f5c gomp_team_barrier_wait_end (libgomp.so.1 + 0x21f5c)
                                                 #2  0x0000e3a22793ef7c gomp_thread_start (libgomp.so.1 + 0x1ef7c)
                                                 #3  0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #4  0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144640:
                                                 #0  0x0000e3a22cacd6a8 __syscall_cancel_arch (libc.so.6 + 0x9d6a8)
                                                 #1  0x0000e3a22cabfd74 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x8fd74)
                                                 #2  0x0000e3a22cac2db0 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x92db0)
                                                 #3  0x0000e3a216968e0c _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEi (onnxruntime_pybind11_state.so + 0xe38e0c)
                                                 #4  0x0000e3a2169691f8 _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEiPN5Eigen19ThreadPoolInterfaceE (onnxruntime_pybind11_state.so + 0xe391f8)
                                                 #5  0x0000e3a216972278 _ZN11onnxruntime12_GLOBAL__N_111PosixThread10ThreadMainEPv (onnxruntime_pybind11_state.so + 0xe42278)
                                                 #6  0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #7  0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144655:
                                                 #0  0x0000e3a22cacd6a8 __syscall_cancel_arch (libc.so.6 + 0x9d6a8)
                                                 #1  0x0000e3a22cabfd74 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x8fd74)
                                                 #2  0x0000e3a22cac2db0 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x92db0)
                                                 #3  0x0000e3a1e87e617c n/a (libopenvino.so.2640 + 0x7d617c)
                                                 #4  0x0000e3a227c3937c execute_native_thread_routine (libstdc++.so.6 + 0xe937c)
                                                 #5  0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #6  0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144662:
                                                 #0  0x0000e3a22cacd6a8 __syscall_cancel_arch (libc.so.6 + 0x9d6a8)
                                                 #1  0x0000e3a22cacd6a8 __syscall_cancel_arch (libc.so.6 + 0x9d6a8)
                                                 #2  0x0000e3a22cac2db0 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x92db0)
                                                 #3  0x0000e3a216968e0c _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEi (onnxruntime_pybind11_state.so + 0xe38e0c)
                                                 #4  0x0000e3a2169691f8 _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEiPN5Eigen19ThreadPoolInterfaceE (onnxruntime_pybind11_state.so + 0xe391f8)
                                                 #5  0x0000e3a216972278 _ZN11onnxruntime12_GLOBAL__N_111PosixThread10ThreadMainEPv (onnxruntime_pybind11_state.so + 0xe42278)
                                                 #6  0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #7  0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144661:
                                                 #0  0x0000e3a22cacd6a8 __syscall_cancel_arch (libc.so.6 + 0x9d6a8)
                                                 #1  0x0000e3a22cacd6a8 __syscall_cancel_arch (libc.so.6 + 0x9d6a8)
                                                 #2  0x0000e3a22cac2db0 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x92db0)
                                                 #3  0x0000e3a2169691f8 _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEiPN5Eigen19ThreadPoolInterfaceE (onnxruntime_pybind11_state.so + 0xe391f8)
                                                 #4  0x0000e3a216972278 _ZN11onnxruntime12_GLOBAL__N_111PosixThread10ThreadMainEPv (onnxruntime_pybind11_state.so + 0xe42278)
                                                 #5  0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #6  0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144645:
                                                 #0  0x0000e3a22cacd6a8 __syscall_cancel_arch (libc.so.6 + 0x9d6a8)
                                                 #1  0x0000e3a22cac2db0 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x92db0)
                                                 #3  0x0000e3a216968e0c _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEi (onnxruntime_pybind11_state.so + 0xe38e0c)
                                                 #4  0x0000e3a2169691f8 _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEiPN5Eigen19ThreadPoolInterfaceE (onnxruntime_pybind11_state.so + 0xe391f8)
                                                 #5  0x0000e3a216972278 _ZN11onnxruntime12_GLOBAL__N_111PosixThread10ThreadMainEPv (onnxruntime_pybind11_state.so + 0xe42278)
                                                 #6  0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #7  0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144656:
                                                 #0  0x0000e3a22cacd6a8 __syscall_cancel_arch (libc.so.6 + 0x9d6a8)
                                                 #1  0x0000e3a22cacd6a8 __syscall_cancel_arch (libc.so.6 + 0x9d6a8)
                                                 #2  0x0000e3a22cac2db0 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x92db0)
                                                 #3  0x0000e3a1e87e617c n/a (libopenvino.so.2640 + 0x7d617c)
                                                 #4  0x0000e3a227c3937c execute_native_thread_routine (libstdc++.so.6 + 0xe937c)
                                                 #5  0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #6  0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144667:
                                                 #0  0x0000e3a22cacd6a8 __syscall_cancel_arch (libc.so.6 + 0x9d6a8)
                                                 #1  0x0000e3a22cacd6a8 __syscall_cancel_arch (libc.so.6 + 0x9d6a8)
                                                 #2  0x0000e3a22cac2db0 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x92db0)
                                                 #3  0x0000e3a22cac2db0 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x92db0)
                                                 #4  0x0000e3a216968e0c _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEi (onnxruntime_pybind11_state.so + 0xe38e0c)
                                                 #5  0x0000e3a2169691f8 _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEiPN5Eigen19ThreadPoolInterfaceE (onnxruntime_pybind11_state.so + 0xe391f8)
                                                 #6  0x0000e3a216972278 _ZN11onnxruntime12_GLOBAL__N_111PosixThread10ThreadMainEPv (onnxruntime_pybind11_state.so + 0xe42278)
                                                 #7  0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #8  0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144642:
                                                 #0  0x0000e3a22cacd6a8 __syscall_cancel_arch (libc.so.6 + 0x9d6a8)
                                                 #1  0x0000e3a22cacd6a8 __syscall_cancel_arch (libc.so.6 + 0x9d6a8)
                                                 #2  0x0000e3a22cac2db0 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x92db0)
                                                 #3  0x0000e3a216968e0c _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEi (onnxruntime_pybind11_state.so + 0xe38e0c)
                                                 #4  0x0000e3a2169691f8 _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEiPN5Eigen19ThreadPoolInterfaceE (onnxruntime_pybind11_state.so + 0xe391f8)
                                                 #5  0x0000e3a2169691f8 _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEiPN5Eigen19ThreadPoolInterfaceE (onnxruntime_pybind11_state.so + 0xe391f8)
                                                 #6  0x0000e3a216972278 _ZN11onnxruntime12_GLOBAL__N_111PosixThread10ThreadMainEPv (onnxruntime_pybind11_state.so + 0xe42278)
                                                 #7  0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #8  0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144663:
                                                 #0  0x0000e3a22cacd6a8 __syscall_cancel_arch (libc.so.6 + 0x9d6a8)
                                                 #1  0x0000e3a22cacd6a8 __syscall_cancel_arch (libc.so.6 + 0x9d6a8)
                                                 #2  0x0000e3a22cac2db0 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x92db0)
                                                 #3  0x0000e3a216968e0c _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEi (onnxruntime_pybind11_state.so + 0xe38e0c)
                                                 #4  0x0000e3a2169691f8 _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEiPN5Eigen19ThreadPoolInterfaceE (onnxruntime_pybind11_state.so + 0xe391f8)
                                                 #5  0x0000e3a216972278 _ZN11onnxruntime12_GLOBAL__N_111PosixThread10ThreadMainEPv (onnxruntime_pybind11_state.so + 0xe42278)
                                                 #6  0x0000e3a216972278 _ZN11onnxruntime12_GLOBAL__N_111PosixThread10ThreadMainEPv (onnxruntime_pybind11_state.so + 0xe42278)
                                                 #7  0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #8  0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144668:
                                                 #0  0x0000e3a22cacd6a8 __syscall_cancel_arch (libc.so.6 + 0x9d6a8)
                                                 #1  0x0000e3a22cacd6a8 __syscall_cancel_arch (libc.so.6 + 0x9d6a8)
                                                 #2  0x0000e3a22cac2db0 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x92db0)
                                                 #3  0x0000e3a216968e0c _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEi (onnxruntime_pybind11_state.so + 0xe38e0c)
                                                 #4  0x0000e3a2169691f8 _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEiPN5Eigen19ThreadPoolInterfaceE (onnxruntime_pybind11_state.so + 0xe391f8)
                                                 #5  0x0000e3a216972278 _ZN11onnxruntime12_GLOBAL__N_111PosixThread10ThreadMainEPv (onnxruntime_pybind11_state.so + 0xe42278)
                                                 #6  0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #7  0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144666:
                                                 #0  0x0000e3a22cacd6a8 __syscall_cancel_arch (libc.so.6 + 0x9d6a8)
                                                 #1  0x0000e3a22cacd6a8 __syscall_cancel_arch (libc.so.6 + 0x9d6a8)
                                                 #2  0x0000e3a22cac2db0 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x92db0)
                                                 #3  0x0000e3a22cac2db0 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x92db0)
                                                 #4  0x0000e3a216968e0c _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEi (onnxruntime_pybind11_state.so + 0xe38e0c)
                                                 #5  0x0000e3a2169691f8 _ZN11onnxruntime11concurrency15ThreadPoolTemplINS_3EnvENS0_20WorkNoCallbackPolicyEE10WorkerLoopEiPN5Eigen19ThreadPoolInterfaceE (onnxruntime_pybind11_state.so + 0xe391f8)
                                                 #6  0x0000e3a216972278 _ZN11onnxruntime12_GLOBAL__N_111PosixThread10ThreadMainEPv (onnxruntime_pybind11_state.so + 0xe42278)
                                                 #7  0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #8  0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 
                                                 Stack trace of thread 144673:
                                                 #0  0x0000e3a20c205d28 _ZNK2cv21resizeGeneric_InvokerINS_13HResizeLinearIhisLi2048ENS_21HResizeLinearVecU8_X4EEENS_13VResizeLinearVec_32s8uEEEEclERKNS_5RangeE (libopencv_imgproc.so.413 + 0x285d28)
                                                 #1  0x0000e3a20bdd7aa8 _ZN2cvL17parallel_for_implERKNS_5RangeERKNS_16ParallelLoopBodyEd._omp_fn.0 (libopencv_core.so.413 + 0x267aa8)
                                                 #2  0x0000e3a20bdd95fc _ZN2cv13parallel_for_ERKNS_5RangeERKNS_16ParallelLoopBodyEd (libopencv_core.so.413 + 0x2695fc)
                                                 #3  0x0000e3a20c206d94 _ZN2cvL14resizeGeneric_INS_13HResizeLinearIhisLi2048ENS_21HResizeLinearVecU8_X4EEENS_13VResizeLinearVec_32s8uEEEEEvRKNS_3MatERS9_PKiPKvSE_SG_iii (libopencv_imgproc.so.413 + 0x286d94)
                                                 #4  0x0000e3a20c20babc _ZN2cv6resizeERKNS_11_InputArrayERKNS_12_OutputArrayENS_5Size_IiEEddi (libopencv_imgproc.so.413 + 0x28babc)
                                                 #5  0x0000e3a212f3c628 _ZL18pyopencv_cv_resizeP7_objectS0_S0_ (cv2.cpython-314-aarch64-linux-gnu.so + 0x48c628)
                                                 #6  0x0000e3a22cf01054 cfunction_call.lto_priv.0 (libpython3.14.so.1.0 + 0x1a1054)
                                                 #7  0x0000e3a22ce6db2c _PyObject_MakeTpCall (libpython3.14.so.1.0 + 0x10db2c)
                                                 #8  0x0000e3a22d045068 _PyEval_EvalFrameDefault (libpython3.14.so.1.0 + 0x2e5068)
                                                 #9  0x0000e3a22d0457ec _PyEval_EvalFrameDefault (libpython3.14.so.1.0 + 0x2e57ec)
                                                 #10 0x0000e3a22d0451cd0 _PyEval_Vector (libpython3.14.so.1.0 + 0x2f1cd0)
                                                 #11 0x0000e3a22ce748e8 method_vectorcall.lto_priv.0 (libpython3.14.so.1.0 + 0x1148e8)
                                                 #12 0x0000e3a22ce6facc _PyObject_Call (libpython3.14.so.1.0 + 0x10facc)
                                                 #13 0x0000e3a22ce748e8 method_vectorcall.lto_priv.0 (libpython3.14.so.1.0 + 0x1148e8)
                                                 #14 0x0000e3a22ce6facc _PyObject_Call (libpython3.14.so.1.0 + 0x10facc)
                                                 #15 0x0000e3a22d1ec594 partial_call.lto_priv.0 (libpython3.14.so.1.0 + 0x48c594)
                                                 #16 0x0000e3a22ce6db2c _PyObject_MakeTpCall (libpython3.14.so.1.0 + 0x10db2c)
                                                 #17 0x0000e3a22ce6dd70 _PyObject_VectorcallTstate.lto_priv.0 (libpython3.14.so.1.0 + 0x10dd70)
                                                 #18 0x0000e3a22d0442d4 _PyEval_EvalFrameDefault (libpython3.14.so.1.0 + 0x2e42d4)
                                                 #19 0x0000e3a22d051cd0 _PyEval_Vector (libpython3.14.so.1.0 + 0x2f1cd0)
                                                 #20 0x0000e3a22ce74960 method_vectorcall.lto_priv.0 (libpython3.14.so.1.0 + 0x114960)
                                                 #21 0x0000e3a22d07a650 context_run.lto_priv.0 (libpython3.14.so.1.0 + 0x31a650)
                                                 #22 0x0000e3a22d0467a8 _PyEval_EvalFrameDefault (libpython3.14.so.1.0 + 0x2e67a8)
                                                 #23 0x0000e3a22d051cd0 _PyEval_Vector (libpython3.14.so.1.0 + 0x2f1cd0)
                                                 #24 0x0000e3a22ce74960 method_vectorcall.lto_priv.0 (libpython3.14.so.1.0 + 0x114960)
                                                 #25 0x0000e3a22d1dc678 thread_run (libpython3.14.so.1.0 + 0x47c678)
                                                 #26 0x0000e3a22d1225e4 pythread_wrapper (libpython3.14.so.1.0 + 0x3c25e4)
                                                 #27 0x0000e3a22cac39cc start_thread (libc.so.6 + 0x939cc)
                                                 #28 0x0000e3a22cb3676c thread_start (libc.so.6 + 0x10676c)
                                                 ELF object binary architecture: AARCH64
Oct 12 14:52:47 cm3588 systemd[1]: systemd-coredump@62-12317-144675_132483-0.service: Deactivated successfully.
Oct 12 14:52:47 cm3588 systemd[1]: systemd-coredump@62-12317-144675_132483-0.service: Consumed 29.810s CPU time over 34.032s wall clock time, 1.7G memory peak, 715.1M read from disk, 1.3G written to disk.
Oct 12 14:52:48 cm3588 machine-learning[144431]: [2026-10-12 14:52:48 +0100] [144431] [WARNING] Worker (pid:144559) was sent SIGILL!
Oct 12 14:52:48 cm3588 immich[10823]: [Nest] 10823  - 12/10/2026, 14:52:48    WARN [Microservices:MachineLearningRepository] Machine learning request to "http://localhost:3003" failed
Oct 12 14:52:48 cm3588 immich[10823]: [Nest] 10823  - 12/10/2026, 14:52:48    WARN [Microservices:MachineLearningRepository] [TypeError: fetch failed] {
Oct 12 14:52:48 cm3588 immich[10823]:   [cause]: SocketError: other side closed
Oct 12 14:52:48 cm3588 immich[10823]:       at Socket.onHttpSocketEnd (node:internal/deps/undici/undici:7833:26)
Oct 12 14:52:48 cm3588 immich[10823]:       at Socket.emit (node:events:526:24)
Oct 12 14:52:48 cm3588 immich[10823]:       at endReadableNT (node:internal/streams/readable:1764:12)
Oct 12 14:52:48 cm3588 immich[10823]:       at process.processTicksAndRejections (node:internal/process/task_queues:90:21) {
Oct 12 14:52:48 cm3588 immich[10823]:     code: 'UND_ERR_SOCKET',
Oct 12 14:52:48 cm3588 immich[10823]:       at Socket.onHttpSocketEnd (node:internal/deps/undici/undici:7833:26)
Oct 12 14:52:48 cm3588 immich[10823]:     code: 'UND_ERR_SOCKET',
Oct 12 14:52:48 cm3588 immich[10823]:     socket: {
Oct 12 14:52:48 cm3588 immich[10823]:       localAddress: '127.0.0.1',
Oct 12 14:52:48 cm3588 immich[10823]:       localPort: 37984,
Oct 12 14:52:48 cm3588 immich[10823]:       remoteAddress: '127.0.0.1',
Oct 12 14:52:48 cm3588 immich[10823]:       remotePort: 3003,
Oct 12 14:52:48 cm3588 immich[10823]:       remoteFamily: 'IPv4',
Oct 12 14:52:48 cm3588 immich[10823]:       timeout: undefined,
Oct 12 14:52:48 cm3588 immich[10823]:       bytesWritten: 233957,
Oct 12 14:52:48 cm3588 immich[10823]:       bytesRead: 0
Oct 12 14:52:48 cm3588 immich[10823]:     }
Oct 12 14:52:48 cm3588 immich[10823]:   }
Oct 12 14:52:48 cm3588 immich[10823]: }
Oct 12 14:52:48 cm3588 immich[10823]: [Nest] 10823  - 12/10/2026, 14:52:48    WARN [Microservices:MachineLearningRepository] Machine learning request to "http://localhost:3003" failed
Oct 12 14:52:48 cm3588 immich[10823]: [Nest] 10823  - 12/10/2026, 14:52:48    WARN [Microservices:MachineLearningRepository] [TypeError: fetch failed] {
Oct 12 14:52:48 cm3588 immich[10823]:   [cause]: SocketError: other side closed
Oct 12 14:52:48 cm3588 immich[10823]:       at Socket.onHttpSocketEnd (node:internal/deps/undici/undici:7833:26)
Oct 12 14:52:48 cm3588 immich[10823]:     code: 'UND_ERR_SOCKET',
Oct 12 14:52:48 cm3588 immich[10823]:     socket: {
Oct 12 14:52:48 cm3588 immich[10823]:       localAddress: '127.0.0.1',
Oct 12 14:52:48 cm3588 immich[10823]:       remoteAddress: '127.0.0.1',
Oct 12 14:52:48 cm3588 immich[10823]:       remotePort: 3003,
Oct 12 14:52:48 cm3588 immich[10823]:       remoteFamily: 'IPv4',
Oct 12 14:52:48 cm3588 immich[10823]:       timeout: undefined,
Oct 12 14:52:48 cm3588 immich[10823]:       bytesWritten: 234034,
Oct 12 14:52:48 cm3588 immich[10823]:       bytesRead: 0
Oct 12 14:52:48 cm3588 immich[10823]:     }
Oct 12 14:52:48 cm3588 immich[10823]:   }
Oct 12 14:52:48 cm3588 immich[10823]: }
Oct 12 14:52:48 cm3588 immich[10823]: [Nest] 10823  - 12/10/2026, 14:52:48   ERROR [Microservices:{"source":"upload","id":"ba9fbfb0-1144-4d9e-9248-0758aa8675ae"}] Unable to run job handler (AssetDetectFaces): Error: Machine learning request '{"facial-recognition":{"detection":{"modelName":"buffalo_l","options":{"minScore":0.7}},"recognition":{"modelName":"buffalo_l"}}}' failed for all URLs
Oct 12 14:52:48 cm3588 immich[10823]: Error: Machine learning request '{"facial-recognition":{"detection":{"modelName":"buffalo_l","options":{"minScore":0.7}},"recognition":{"modelName":"buffalo_l"}}}' failed for all URLs
Oct 12 14:52:48 cm3588 immich[10823]:     at MachineLearningRepository.predict (file:///nix/store/rcpihb5iw8pksidgd6xf2znhccca839i-immich-3.3.1/lib/node_modules/immich/dist/repositories/machine-learning.repository.js:114:15)
Oct 12 14:52:48 cm3588 immich[10823]:     at async MachineLearningRepository.detectFaces (file:///nix/store/rcpihb5iw8pksidgd6xf2znhccca839i-immich-3.3.1/lib/node_modules/immich/dist/repositories/machine-learning.repository.js:123:26)
Oct 12 14:52:48 cm3588 immich[10823]:     at async PersonService.handleDetectFaces (file:///nix/store/rcpihb5iw8pksidgd6xf2znhccca839i-immich-3.3.1/lib/node_modules/immich/dist/services/person.service.js:306:52)
Oct 12 14:52:48 cm3588 immich[10823]:     at async JobService.onJobRun (file:///nix/store/rcpihb5iw8pksidgd6xf2znhccca839i-immich-3.3.1/lib/node_modules/immich/dist/services/job.service.js:75:30)
Oct 12 14:52:48 cm3588 immich[10823]:     at async EventRepository.onEvent (file:///nix/store/rcpihb5iw8pksidgd6xf2znhccca839i-immich-3.3.1/lib/node_modules/immich/dist/repositories/event.repository.js:85:13)
Oct 12 14:52:48 cm3588 immich[10823]:     at async /nix/store/rcpihb5iw8pksidgd6xf2znhccca839i-immich-3.3.1/lib/node_modules/immich/node_modules/.pnpm/bullmq@5.81.5_supports-color@8.1.1/node_modules/bullmq/dist/cjs/classes/worker.js:636:32
Oct 12 14:52:48 cm3588 immich[10823]: [Nest] 10823  - 12/10/2026, 14:52:48   ERROR [Microservices:{"source":"upload","id":"ba9fbfb0-1144-4d9e-9248-0758aa8675ae"}] Unable to run job handler (SmartSearch): Error: Machine learning request '{"clip":{"visual":{"modelName":"ViT-B-32__openai"}}}' failed for all URLs
Oct 12 14:52:48 cm3588 immich[10823]: Error: Machine learning request '{"clip":{"visual":{"modelName":"ViT-B-32__openai"}}}' failed for all URLs
Oct 12 14:52:48 cm3588 immich[10823]:     at MachineLearningRepository.predict (file:///nix/store/rcpihb5iw8pksidgd6xf2znhccca839i-immich-3.3.1/lib/node_modules/immich/dist/repositories/machine-learning.repository.js:114:15)
Oct 12 14:52:48 cm3588 immich[10823]:     at async MachineLearningRepository.encodeImage (file:///nix/store/rcpihb5iw8pksidgd6xf2znhccca839i-immich-3.3.1/lib/node_modules/immich/dist/repositories/machine-learning.repository.js:132:26)
Oct 12 14:52:48 cm3588 immich[10823]:     at async SmartInfoService.handleEncodeClip (file:///nix/store/rcpihb5iw8pksidgd6xf2znhccca839i-immich-3.3.1/lib/node_modules/immich/dist/services/smart-info.service.js:80:27)
Oct 12 14:52:48 cm3588 immich[10823]:     at async JobService.onJobRun (file:///nix/store/rcpihb5iw8pksidgd6xf2znhccca839i-immich-3.3.1/lib/node_modules/immich/dist/services/job.service.js:75:30)
Oct 12 14:52:48 cm3588 immich[10823]:     at async EventRepository.onEvent (file:///nix/store/rcpihb5iw8pksidgd6xf2znhccca839i-immich-3.3.1/lib/node_modules/immich/dist/services/event.repository.js:85:13)
Oct 12 14:52:48 cm3588 immich[10823]: [Nest] 10823  - 12/10/2026, 14:52:48   ERROR [Microservices:{"source":"upload","id":"ba9fbfb0-1144-4d9e-9248-0758aa8675ae"}] Unable to run job handler (AssetDetectFaces): Error: Machine learning request '{"facial-recognition":{"detection":{"modelName":"buffalo_l","options":{"minScore":0.7}},"recognition":{"modelName":"buffalo_l"}}}' failed for all URLs
Oct 12 14:52:48 cm3588 immich[10823]: Error: Machine learning request '{"facial-recognition":{"detection":{"modelName":"buffalo_l","options":{"minScore":0.7}},"recognition":{"modelName":"buffalo_l"}}}' failed for all URLs
Oct 12 14:52:48 cm3588 immich[10823]:     at MachineLearningRepository.predict (file:///nix/store/rcpihb5iw8pksidgd6xf2znhccca839i-immich-3.3.1/lib/node_modules/immich/dist/repositories/machine-learning.repository.js:114:15)
Oct 12 14:52:48 cm3588 immich[10823]:     at async MachineLearningRepository.detectFaces (file:///nix/store/rcpihb5iw8pksidgd6xf2znhccca839i-immich-3.3.1/lib/node_modules/immich/dist/services/machine-learning.repository.js:123:26)
Oct 12 14:52:48 cm3588 immich[10823]:     at async PersonService.handleDetectFaces (file:///nix/store/rcpihb5iw8pksidgd6xf2znhccca839i-immich-3.3.1/lib/node_modules/immich/dist/services/person.service.js:306:52)
Oct 12 14:52:48 cm3588 immich[10823]:     at async JobService.onJobRun (file:///nix/store/rcpihb5iw8pksidgd6xf2znhccca839i-immich-3.3.1/lib/node_modules/immich/dist/services/job.service.js:75:30)
Oct 12 14:52:48 cm3588 immich[10823]:     at async EventRepository.onEvent (file:///nix/store/rcpihb5iw8pksidgd6xf2znhccca839i-immich-3.3.1/lib/node_modules/immich/dist/services/event.repository.js:85:13)
Oct 12 14:52:48 cm3588 immich[10823]:     at async /nix/store/rcpihb5iw8pksidgd6xf2znhccca839i-immich-3.3.1/lib/node_modules/immich/node_modules/.pnpm/bullmq@5.81.5_supports-color@8.1.1/node_modules/bullmq/dist/cjs/classes/worker.js:636:32
Oct 12 14:52:48 cm3588 machine-learning[144709]: [2026-10-12 14:52:48 +0100] [144709] [INFO] Booting worker with pid: 144709
Oct 12 14:52:48 cm3588 machine-learning[144431]: [2026-10-12 14:52:48 +0100] [144431] [ERROR] Control server error: [Errno 1] Operation not permitted: '/var/empty/.gunicorn'
Oct 12 14:52:48 cm3588 machine-learning[144709]: 2026-10-12 14:52:48.377219546 [W:onnxruntime:Default, device_discovery.cc:283 GetGpuDevices] Failed to detect devices under "/sys/class/drm/card0": device_discovery.cc:93 ReadFileContents Failed to open file: "/sys/class/drm/card0/device/vendor"
Oct 12 14:52:49 cm3588 machine-learning[144709]: [2026-10-12 14:52:49 +0100] [144709] [INFO] Started server process [144709]
Oct 12 14:52:49 cm3588 machine-learning[144709]: [2026-10-12 14:52:49 +0100] [144709] [INFO] Application startup complete.
```
