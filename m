From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.gst-python
Date: Mon, 01 Dec 2025 18:39:17 +0000
Message-ID: <454955.c3598272335@nixpkgs.nixlore.dev>
In-Reply-To: <454955@nixpkgs.nixlore.dev>
References: <454955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454955#issuecomment-3598272335
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reopening. We still have a problem with tests timing out. They're not being called in the `checkPhase`, but directly as part of the build. `doCheck = false` is  no-op as far as these tests are concerned.

From https://hydra.nixos.org/build/311170764/nixlog/3
```sh
ninja: Entering directory `/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build'
ninja: no work to do.
Test gst time out (After 30 seconds)          30/30s
1/4 Test gst                 TIMEOUT        30.14s   killed by signal 15 SIGTERM
>>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GST_OVERRIDE_SRC_PATH=/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/testsuite/../gi/overrides GST_PLUGIN_LOADING_WHITELIST=gstreamer:gst-plugins-base:gst-python@/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build MESON_TEST_ITERATION=1 MALLOC_PERTURB_=108 GST_OVERRIDE_BUILD_PATH=/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/testsuite/../gi/overrides GST_PLUGIN_PATH_1_0=/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build:/nix/store/glyhql2ry9fqlkn28ssgkyjafl33z5cz-gstreamer-1.26.3/lib/gstreamer-1.0:/nix/store/l1xnakm322fryvq28cfbq6qx8pnkslg7-gst-plugins-base-1.26.3/lib/gstreamer-1.0:/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/plugin:/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/testsuite ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 GST_REGISTRY='/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/testsuite/Test gst.registry' UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /nix/store/7jg8qwj1ipjiyrd3c2v99xpxi09h6g73-python3-3.12.12/bin/python3.12 /private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/../testsuite/runtests.py test_gst.py
 ✀  
stderr:

(gst-plugin-scanner:65640): GStreamer-WARNING **: 06:31:39.713: Failed to load plugin '/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/gi/overrides/_gi_gst.cpython-312-darwin.so': dlopen(/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/gi/overrides/_gi_gst.cpython-312-darwin.so, 0x0006): symbol not found in flat namespace '_PyBool_Type'

(gst-plugin-scanner:65640): GStreamer-WARNING **: 06:31:40.345: Failed to load plugin '/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/gi/overrides/_gi_gst_analytics.cpython-312-darwin.so': dlopen(/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/gi/overrides/_gi_gst_analytics.cpython-312-darwin.so, 0x0006): symbol not found in flat namespace '_PyCapsule_Type'


Test plugins time out (After 30 seconds)   30/30s
2/4 Test plugins             TIMEOUT        30.22s   killed by signal 15 SIGTERM
>>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GST_OVERRIDE_SRC_PATH=/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/testsuite/../gi/overrides GST_PLUGIN_LOADING_WHITELIST=gstreamer:gst-plugins-base:gst-python@/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build MESON_TEST_ITERATION=1 GST_OVERRIDE_BUILD_PATH=/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/testsuite/../gi/overrides GST_PLUGIN_PATH_1_0=/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build:/nix/store/glyhql2ry9fqlkn28ssgkyjafl33z5cz-gstreamer-1.26.3/lib/gstreamer-1.0:/nix/store/l1xnakm322fryvq28cfbq6qx8pnkslg7-gst-plugins-base-1.26.3/lib/gstreamer-1.0:/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/plugin:/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/testsuite MALLOC_PERTURB_=178 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GST_REGISTRY='/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/testsuite/Test plugins.registry' /nix/store/7jg8qwj1ipjiyrd3c2v99xpxi09h6g73-python3-3.12.12/bin/python3.12 /private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/../testsuite/runtests.py test_plugin.py
 ✀  
stderr:

(gst-plugin-scanner:65639): GStreamer-WARNING **: 06:31:39.712: Failed to load plugin '/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/gi/overrides/_gi_gst.cpython-312-darwin.so': dlopen(/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/gi/overrides/_gi_gst.cpython-312-darwin.so, 0x0006): symbol not found in flat namespace '_PyBool_Type'

(gst-plugin-scanner:65639): GStreamer-WARNING **: 06:31:40.345: Failed to load plugin '/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/gi/overrides/_gi_gst_analytics.cpython-312-darwin.so': dlopen(/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/gi/overrides/_gi_gst_analytics.cpython-312-darwin.so, 0x0006): symbol not found in flat namespace '_PyCapsule_Type'


Test fundamentals time out (After 30 seconds)
3/4 Test fundamentals        TIMEOUT        30.23s   killed by signal 15 SIGTERM
>>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GST_REGISTRY='/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/testsuite/Test fundamentals.registry' GST_OVERRIDE_SRC_PATH=/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/testsuite/../gi/overrides GST_PLUGIN_LOADING_WHITELIST=gstreamer:gst-plugins-base:gst-python@/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build MESON_TEST_ITERATION=1 MALLOC_PERTURB_=198 GST_OVERRIDE_BUILD_PATH=/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/testsuite/../gi/overrides GST_PLUGIN_PATH_1_0=/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build:/nix/store/glyhql2ry9fqlkn28ssgkyjafl33z5cz-gstreamer-1.26.3/lib/gstreamer-1.0:/nix/store/l1xnakm322fryvq28cfbq6qx8pnkslg7-gst-plugins-base-1.26.3/lib/gstreamer-1.0:/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/plugin:/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/testsuite ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /nix/store/7jg8qwj1ipjiyrd3c2v99xpxi09h6g73-python3-3.12.12/bin/python3.12 /private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/../testsuite/runtests.py test_types.py
 ✀  
stderr:

(gst-plugin-scanner:65638): GStreamer-WARNING **: 06:31:39.712: Failed to load plugin '/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/gi/overrides/_gi_gst.cpython-312-darwin.so': dlopen(/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/gi/overrides/_gi_gst.cpython-312-darwin.so, 0x0006): symbol not found in flat namespace '_PyBool_Type'

(gst-plugin-scanner:65638): GStreamer-WARNING **: 06:31:40.345: Failed to load plugin '/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/gi/overrides/_gi_gst_analytics.cpython-312-darwin.so': dlopen(/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/gi/overrides/_gi_gst_analytics.cpython-312-darwin.so, 0x0006): symbol not found in flat namespace '_PyCapsule_Type'


Test analytics time out (After 30 seconds) 30/30s
4/4 Test analytics           TIMEOUT        30.23s   killed by signal 15 SIGTERM
>>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GST_OVERRIDE_SRC_PATH=/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/testsuite/../gi/overrides GST_PLUGIN_LOADING_WHITELIST=gstreamer:gst-plugins-base:gst-python@/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build GI_TYPELIB_PATH=/nix/store/papv53lfi9dy6aa2h9ni4ksgh7b5hnsv-glib-2.84.3/lib/girepository-1.0:/nix/store/pli0v3z9ssbc6zy2pf63w6nmgjygklz0-gobject-introspection-1.84.0/lib/girepository-1.0:/nix/store/78vd4ygj2dpgc42mx0vnlyk39iq1pqnr-gst-plugins-bad-1.26.3/lib/girepository-1.0:/nix/store/5648zffgw3fnahk31ggvv98pxzxc6bf6-gst-rtsp-server-1.26.3/lib/girepository-1.0:/nix/store/glyhql2ry9fqlkn28ssgkyjafl33z5cz-gstreamer-1.26.3/lib/girepository-1.0:/nix/store/l1xnakm322fryvq28cfbq6qx8pnkslg7-gst-plugins-base-1.26.3/lib/girepository-1.0:/nix/store/4rz0f8ipz4h3jvygcspfr5mcgdiidh5p-gobject-introspection-wrapped-1.84.0/lib/girepository-1.0:/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/../gst-plugins-bad/gst-libs/gst/analytics:/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/../gst-plugins-base/gst-libs/gst/video MALLOC_PERTURB_=243 DYLD_LIBRARY_PATH=/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/../gst-plugins-bad/gst-libs/gst/analytics:/nix/store/glyhql2ry9fqlkn28ssgkyjafl33z5cz-gstreamer-1.26.3/lib:/nix/store/l1xnakm322fryvq28cfbq6qx8pnkslg7-gst-plugins-base-1.26.3/lib:/nix/store/l1xnakm322fryvq28cfbq6qx8pnkslg7-gst-plugins-base-1.26.3/lib:/nix/store/glyhql2ry9fqlkn28ssgkyjafl33z5cz-gstreamer-1.26.3/lib:/nix/store/glyhql2ry9fqlkn28ssgkyjafl33z5cz-gstreamer-1.26.3/lib:/nix/store/l1xnakm322fryvq28cfbq6qx8pnkslg7-gst-plugins-base-1.26.3/lib:/nix/store/glyhql2ry9fqlkn28ssgkyjafl33z5cz-gstreamer-1.26.3/lib:/nix/store/l1xnakm322fryvq28cfbq6qx8pnkslg7-gst-plugins-base-1.26.3/lib:/nix/store/l1xnakm322fryvq28cfbq6qx8pnkslg7-gst-plugins-base-1.26.3/lib:/nix/store/l1xnakm322fryvq28cfbq6qx8pnkslg7-gst-plugins-base-1.26.3/lib:/nix/store/l1xnakm322fryvq28cfbq6qx8pnkslg7-gst-plugins-base-1.26.3/lib:/nix/store/l1xnakm322fryvq28cfbq6qx8pnkslg7-gst-plugins-base-1.26.3/lib:/nix/store/l1xnakm322fryvq28cfbq6qx8pnkslg7-gst-plugins-base-1.26.3/lib:/nix/store/l1xnakm322fryvq28cfbq6qx8pnkslg7-gst-plugins-base-1.26.3/lib:/nix/store/78vd4ygj2dpgc42mx0vnlyk39iq1pqnr-gst-plugins-bad-1.26.3/lib:/nix/store/5648zffgw3fnahk31ggvv98pxzxc6bf6-gst-rtsp-server-1.26.3/lib:/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/../gst-plugins-base/gst-libs/gst/video:/nix/store/glyhql2ry9fqlkn28ssgkyjafl33z5cz-gstreamer-1.26.3/lib:/nix/store/l1xnakm322fryvq28cfbq6qx8pnkslg7-gst-plugins-base-1.26.3/lib:/nix/store/l1xnakm322fryvq28cfbq6qx8pnkslg7-gst-plugins-base-1.26.3/lib:/nix/store/glyhql2ry9fqlkn28ssgkyjafl33z5cz-gstreamer-1.26.3/lib:/nix/store/glyhql2ry9fqlkn28ssgkyjafl33z5cz-gstreamer-1.26.3/lib:/nix/store/l1xnakm322fryvq28cfbq6qx8pnkslg7-gst-plugins-base-1.26.3/lib:/nix/store/glyhql2ry9fqlkn28ssgkyjafl33z5cz-gstreamer-1.26.3/lib:/nix/store/l1xnakm322fryvq28cfbq6qx8pnkslg7-gst-plugins-base-1.26.3/lib:/nix/store/l1xnakm322fryvq28cfbq6qx8pnkslg7-gst-plugins-base-1.26.3/lib:/nix/store/l1xnakm322fryvq28cfbq6qx8pnkslg7-gst-plugins-base-1.26.3/lib:/nix/store/l1xnakm322fryvq28cfbq6qx8pnkslg7-gst-plugins-base-1.26.3/lib:/nix/store/l1xnakm322fryvq28cfbq6qx8pnkslg7-gst-plugins-base-1.26.3/lib:/nix/store/l1xnakm322fryvq28cfbq6qx8pnkslg7-gst-plugins-base-1.26.3/lib:/nix/store/l1xnakm322fryvq28cfbq6qx8pnkslg7-gst-plugins-base-1.26.3/lib:/nix/store/78vd4ygj2dpgc42mx0vnlyk39iq1pqnr-gst-plugins-bad-1.26.3/lib:/nix/store/5648zffgw3fnahk31ggvv98pxzxc6bf6-gst-rtsp-server-1.26.3/lib MESON_TEST_ITERATION=1 GST_OVERRIDE_BUILD_PATH=/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/testsuite/../gi/overrides GST_REGISTRY='/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/testsuite/Test analytics.registry' GST_PLUGIN_PATH_1_0=/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build:/nix/store/glyhql2ry9fqlkn28ssgkyjafl33z5cz-gstreamer-1.26.3/lib/gstreamer-1.0:/nix/store/l1xnakm322fryvq28cfbq6qx8pnkslg7-gst-plugins-base-1.26.3/lib/gstreamer-1.0:/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/plugin:/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/testsuite ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /nix/store/7jg8qwj1ipjiyrd3c2v99xpxi09h6g73-python3-3.12.12/bin/python3.12 /private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/../testsuite/runtests.py test_analytics.py
 ✀  
stderr:

(gst-plugin-scanner:65641): GStreamer-WARNING **: 06:31:40.377: Failed to load plugin '/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/gi/overrides/_gi_gst.cpython-312-darwin.so': dlopen(/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/gi/overrides/_gi_gst.cpython-312-darwin.so, 0x0006): symbol not found in flat namespace '_PyBool_Type'

(gst-plugin-scanner:65641): GStreamer-WARNING **: 06:31:40.389: Failed to load plugin '/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/gi/overrides/_gi_gst_analytics.cpython-312-darwin.so': dlopen(/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/gi/overrides/_gi_gst_analytics.cpython-312-darwin.so, 0x0006): symbol not found in flat namespace '_PyCapsule_Type'


Summary of Failures:

1/4 Test gst          TIMEOUT        30.14s   killed by signal 15 SIGTERM
2/4 Test plugins      TIMEOUT        30.22s   killed by signal 15 SIGTERM
3/4 Test fundamentals TIMEOUT        30.23s   killed by signal 15 SIGTERM
4/4 Test analytics    TIMEOUT        30.23s   killed by signal 15 SIGTERM
```

---

### Root cause

`meson` is calling [`runtests.py`](https://github.com/GStreamer/gstreamer/blob/b624c032a159ed73f66545b74a12b3f7499bce99/subprojects/gst-python/testsuite/meson.build#L1) which, unfortunately, is built on `unittest`. There's no way to disable individual tests in `unittest`.

I think the immediate fix is to remove [`${src.name}/testsuite`](https://github.com/GStreamer/gstreamer/tree/b624c032a159ed73f66545b74a12b3f7499bce99/subprojects/gst-python/testsuite) when running on Darwin. Bumping the timeouts is also an option, but we're rolling the dice on whether that would work in Hydra.
