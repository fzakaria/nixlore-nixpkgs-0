From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langgraph-sdk: 0.4.10 -> 0.4.14
Date: Mon, 09 Nov 2026 20:23:43 +0000
Message-ID: <585204.c6750536487@nixpkgs.nixlore.dev>
In-Reply-To: <585204@nixpkgs.nixlore.dev>
References: <585204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585204#issuecomment-6750536487
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585204 --checkout commit`
Commit: `a6fe43720e5a1620dc2923580ef8fd1c941134dd`

---
### `aarch64-darwin`

  ❌ 6 packages failed to build:

- python313Packages.mmcv
- python313Packages.nemo-relay
- python313Packages.daft
- python314Packages.daft
- python314Packages.nemo-relay
- python314Packages.mmcv

  ✅ 51 packages built:

- langgraph-cli
- mlflow-server
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.databricks-sdk
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-aws
- python313Packages.langchain-classic
- python313Packages.langchain-community
- python313Packages.langchain-mongodb
- python313Packages.langchain-openai
- python313Packages.langchain-sail
- python313Packages.langchain-xai
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-cli
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-sdk
- python313Packages.langchain-deepseek
- python313Packages.langgraph-store-mongodb
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.mlflow
- python313Packages.mmengine
- python313Packages.sagemaker-mlflow
- python314Packages.databricks-sdk
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-aws
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-classic
- python314Packages.langchain-community
- python314Packages.langchain-deepseek
- python314Packages.langchain-mongodb
- python314Packages.langchain-openai
- python314Packages.langchain-sail
- python314Packages.langchain-xai
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-cli
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-sdk
- python314Packages.langgraph-store-mongodb
- python314Packages.mlflow
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.sagemaker-mlflow
- python314Packages.mmengine
- open-webui

---

Error logs: `aarch64-darwin`

python313Packages.mmcv
<pre>        with_cuda=with_cuda,
        ^^^^^^^^^^^^^^^^^^^^
        with_sycl=with_sycl)
        ^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/wgqyyqs8nbyd3896wwk1y1dcycjh05s9-python3.13-torch-2.14.1/lib/python3.13/site-packages/torch/utils/cpp_extension.py&quot;, line 2487, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
    ~~~~~~~~~~~~~~~~^
        build_directory,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        # that failed to build but there isn&#x27;t a good way to get it here.
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        error_prefix=&#x27;Error compiling objects for extension&#x27;)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/wgqyyqs8nbyd3896wwk1y1dcycjh05s9-python3.13-torch-2.14.1/lib/python3.13/site-packages/torch/utils/cpp_extension.py&quot;, line 2923, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.nemo-relay
<pre>  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_aarch64-apple-darwin
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_aarch64_apple_darwin
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64-apple-darwin
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64_apple_darwin
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR

  --- stderr

  thread &#x27;main&#x27; (1450325) panicked at /nix/var/nix/builds/nix-87373-492657875/nemo-relay-0.7.3-vendor/source-registry-0/aws-lc-sys-0.43.0/builder/main.rs:695:9:
  AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
  Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
  Re-run with `-vv` to see why each discovered candidate was rejected.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO CARGO_ENCODED_RUSTFLAGS=&quot;-Cforce-frame-pointers=yes\u{1f}-C\u{1f}link-arg=-undefined\u{1f}-C\u{1f}link-arg=dynamic_lookup&quot; PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_CONFIG_FILE=&quot;/nix/var/nix/builds/nix-87373-492657875/source/target/maturin/pyo3-config-aarch64-apple-darwin-3.13-abi3.txt&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.13-64bit&quot; PYO3_PYTHON=&quot;/nix/store/h6hvazn2xcwak078z715jclval02d3dl-python3-3.13.18/bin/python3.13&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/h6hvazn2xcwak078z715jclval02d3dl-python3-3.13.18/bin/python3.13&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;8&quot; &quot;--profile&quot; &quot;release&quot; &quot;--features&quot; &quot;pyo3/extension-module&quot; &quot;--target&quot; &quot;aarch64-apple-darwin&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/nix/var/nix/builds/nix-87373-492657875/source/crates/python/Cargo.toml&quot; &quot;--lib&quot; &quot;--crate-type&quot; &quot;cdylib&quot; &quot;--&quot; &quot;-C&quot; &quot;link-args=-Wl,-install_name,@rpath/nemo_relay._native.abi3.so&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>

python314Packages.nemo-relay
<pre>  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_aarch64-apple-darwin
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_aarch64_apple_darwin
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64-apple-darwin
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64_apple_darwin
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR

  --- stderr

  thread &#x27;main&#x27; (1837430) panicked at /nix/var/nix/builds/nix-87373-492657909/nemo-relay-0.7.3-vendor/source-registry-0/aws-lc-sys-0.43.0/builder/main.rs:695:9:
  AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
  Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
  Re-run with `-vv` to see why each discovered candidate was rejected.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO CARGO_ENCODED_RUSTFLAGS=&quot;-Cforce-frame-pointers=yes\u{1f}-C\u{1f}link-arg=-undefined\u{1f}-C\u{1f}link-arg=dynamic_lookup&quot; PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_CONFIG_FILE=&quot;/nix/var/nix/builds/nix-87373-492657909/source/target/maturin/pyo3-config-aarch64-apple-darwin-3.14-abi3.txt&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.14-64bit&quot; PYO3_PYTHON=&quot;/nix/store/3j0hvszcqcb2vwm5dz0xxfb06cx49k86-python3-3.14.10/bin/python3.14&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/3j0hvszcqcb2vwm5dz0xxfb06cx49k86-python3-3.14.10/bin/python3.14&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;8&quot; &quot;--profile&quot; &quot;release&quot; &quot;--features&quot; &quot;pyo3/extension-module&quot; &quot;--target&quot; &quot;aarch64-apple-darwin&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/nix/var/nix/builds/nix-87373-492657909/source/crates/python/Cargo.toml&quot; &quot;--lib&quot; &quot;--crate-type&quot; &quot;cdylib&quot; &quot;--&quot; &quot;-C&quot; &quot;link-args=-Wl,-install_name,@rpath/nemo_relay._native.abi3.so&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>

python314Packages.mmcv
<pre>        with_cuda=with_cuda,
        ^^^^^^^^^^^^^^^^^^^^
        with_sycl=with_sycl)
        ^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/pdlsrvxhiprwfk30dlk36ibc3vsmfchq-python3.14-torch-2.14.1/lib/python3.14/site-packages/torch/utils/cpp_extension.py&quot;, line 2487, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
    ~~~~~~~~~~~~~~~~^
        build_directory,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        # that failed to build but there isn&#x27;t a good way to get it here.
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        error_prefix=&#x27;Error compiling objects for extension&#x27;)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/pdlsrvxhiprwfk30dlk36ibc3vsmfchq-python3.14-torch-2.14.1/lib/python3.14/site-packages/torch/utils/cpp_extension.py&quot;, line 2923, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
