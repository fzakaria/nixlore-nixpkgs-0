From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] onnxruntime: add support for openvino execution provider
Date: Mon, 19 Jan 2026 12:40:06 +0000
Message-ID: <457745.rc2704618902@nixpkgs.nixlore.dev>
In-Reply-To: <457745.patch.b6797ca3622e@nixpkgs.nixlore.dev>
References: <457745@nixpkgs.nixlore.dev> <457745.patch.b6797ca3622e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457745#discussion_r2704618902
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvino/cmake-install-paths.patch b/pkgs/by-name/op/openvino/cmake-install-paths.patch
> @@ -0,0 +1,145 @@
> [...]
> +-        set(OV_CPACK_RUNTIMEDIR runtime/lib/${ARCH_FOLDER})
> +-        set(OV_CPACK_ARCHIVEDIR runtime/lib/${ARCH_FOLDER})
> ++        set(OV_CPACK_LIBRARYDIR "${CMAKE_INSTALL_LIBDIR}")
> ++        set(OV_CPACK_RUNTIMEDIR "${CMAKE_INSTALL_LIBDIR}")
> ++        set(OV_CPACK_ARCHIVEDIR "${CMAKE_INSTALL_LIBDIR}")
> +     endif()
> +-    set(OV_CPACK_PLUGINSDIR ${OV_CPACK_RUNTIMEDIR})
> ++    set(OV_CPACK_PLUGINSDIR "${OV_CPACK_RUNTIMEDIR}/openvino")

```suggestion
+    set(OV_CPACK_PLUGINSDIR "${OV_CPACK_RUNTIMEDIR}")
```
either this, or we'll have to fix how plugins are loaded somewhere else. I went and compiled https://github.com/openvinotoolkit/openvino/blob/2025.2.1/samples/cpp/hello_query_device/main.cpp & ran it with strace, it had trouble finding the `libopenvino_intel_gpu_plugin.so` inside the nested `openvino` directory.
