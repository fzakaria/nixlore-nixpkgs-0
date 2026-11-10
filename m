From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glitchtip: fix build with system libs
Date: Tue, 10 Nov 2026 17:34:58 +0000
Message-ID: <585728.c6774504517@nixpkgs.nixlore.dev>
In-Reply-To: <585728@nixpkgs.nixlore.dev>
References: <585728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585728#issuecomment-6774504517
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585728 --checkout commit`
Commit: `f0192fa20e25a44a35d2b1739ab6d12881408149`

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- python314Packages.django-vcache
- python313Packages.django-vcache

---

python314Packages.django-vcache
<pre>   Compiling tokio-rustls v0.26.4
   Compiling redis v1.4.1
   Compiling vcache-core v3.2.0 (/nix/var/nix/builds/nix-4631-431069844/source/crates/vcache-core)
error[E0599]: no method named `set_user_timeout` found for struct `TcpSettings` in the current scope
  --&gt; crates/vcache-core/src/connection.rs:98:10
   |
95 | /     redis::io::tcp::TcpSettings::default()
96 | |         .set_nodelay(true)
97 | |         .set_keepalive(keepalive)
98 | |         .set_user_timeout(Duration::from_secs(45))
   | |         -^^^^^^^^^^^^^^^^ method not found in `TcpSettings`
   | |_________|
   |

For more information about this error, try `rustc --explain E0599`.
error: could not compile `vcache-core` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO CARGO_ENCODED_RUSTFLAGS=&quot;-Cforce-frame-pointers=yes\u{1f}-C\u{1f}link-arg=-undefined\u{1f}-C\u{1f}link-arg=dynamic_lookup&quot; PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.14-64bit&quot; PYO3_PYTHON=&quot;/nix/store/3j0hvszcqcb2vwm5dz0xxfb06cx49k86-python3-3.14.10/bin/python3.14&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/3j0hvszcqcb2vwm5dz0xxfb06cx49k86-python3-3.14.10/bin/python3.14&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;10&quot; &quot;--profile&quot; &quot;release&quot; &quot;--features&quot; &quot;pyo3/extension-module&quot; &quot;--target&quot; &quot;aarch64-apple-darwin&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/nix/var/nix/builds/nix-4631-431069844/source/crates/vcache-pyo3/Cargo.toml&quot; &quot;--lib&quot; &quot;--crate-type&quot; &quot;cdylib&quot; &quot;--&quot; &quot;-C&quot; &quot;link-args=-Wl,-install_name,@rpath/django_vcache._driver.cpython-314-darwin.so&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>

python313Packages.django-vcache
<pre>   Compiling tokio-rustls v0.26.4
   Compiling redis v1.4.1
   Compiling vcache-core v3.2.0 (/nix/var/nix/builds/nix-4631-431069843/source/crates/vcache-core)
error[E0599]: no method named `set_user_timeout` found for struct `TcpSettings` in the current scope
  --&gt; crates/vcache-core/src/connection.rs:98:10
   |
95 | /     redis::io::tcp::TcpSettings::default()
96 | |         .set_nodelay(true)
97 | |         .set_keepalive(keepalive)
98 | |         .set_user_timeout(Duration::from_secs(45))
   | |         -^^^^^^^^^^^^^^^^ method not found in `TcpSettings`
   | |_________|
   |

For more information about this error, try `rustc --explain E0599`.
error: could not compile `vcache-core` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO CARGO_ENCODED_RUSTFLAGS=&quot;-Cforce-frame-pointers=yes\u{1f}-C\u{1f}link-arg=-undefined\u{1f}-C\u{1f}link-arg=dynamic_lookup&quot; PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.13-64bit&quot; PYO3_PYTHON=&quot;/nix/store/h6hvazn2xcwak078z715jclval02d3dl-python3-3.13.18/bin/python3.13&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/h6hvazn2xcwak078z715jclval02d3dl-python3-3.13.18/bin/python3.13&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;10&quot; &quot;--profile&quot; &quot;release&quot; &quot;--features&quot; &quot;pyo3/extension-module&quot; &quot;--target&quot; &quot;aarch64-apple-darwin&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/nix/var/nix/builds/nix-4631-431069843/source/crates/vcache-pyo3/Cargo.toml&quot; &quot;--lib&quot; &quot;--crate-type&quot; &quot;cdylib&quot; &quot;--&quot; &quot;-C&quot; &quot;link-args=-Wl,-install_name,@rpath/django_vcache._driver.cpython-313-darwin.so&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>
