From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xr-chaperone: init at 0-unstable-2026-05-20
Date: Fri, 24 Apr 2026 16:39:02 +0000
Message-ID: <513111.c4314779738@nixpkgs.nixlore.dev>
In-Reply-To: <513111@nixpkgs.nixlore.dev>
References: <513111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513111#issuecomment-4314779738
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513111`
Commit: [`ffb41094fa908de418bbcd0482a85060d7e862a9`](https://github.com/NixOS/nixpkgs/commit/ffb41094fa908de418bbcd0482a85060d7e862a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ffb41094fa908de418bbcd0482a85060d7e862a9..pull/513111/head))
Merge: [`730d8f2ed1566e915b30a905f0b85f4c6d54be56`](https://github.com/NixOS/nixpkgs/commit/730d8f2ed1566e915b30a905f0b85f4c6d54be56)

Logs: https://github.com/ToasterUwU/nixpkgs-review-gha/actions/runs/24899457080

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xr-chaperone

---
### `aarch64-linux`

  :x: 1 package failed to build:

- xr-chaperone

---

Error logs: `aarch64-linux`

xr-chaperone
<pre>
error[E0308]: mismatched types
   --&gt; src/xr_session.rs:68:17
    |
 66 |             xr_instance.create_vulkan_device(
    |                         -------------------- arguments to this method are incorrect
 67 |                 system_id,
 68 |                 instance_addr,
    |                 ^^^^^^^^^^^^^ expected `u8`, found `i8`
    |
    = note: expected fn pointer `unsafe extern &quot;system&quot; fn(_, *const u8) -&gt; std::option::Option&lt;_&gt;`
               found fn pointer `unsafe extern &quot;system&quot; fn(_, *const i8) -&gt; std::option::Option&lt;_&gt;`
note: method defined here
   --&gt; /build/xr-chaperone-0-unstable-2026-03-16-vendor/source-registry-0/openxr-0.21.1/src/instance.rs:344:19
    |
344 |     pub unsafe fn create_vulkan_device(
    |                   ^^^^^^^^^^^^^^^^^^^^

For more information about this error, try `rustc --explain E0308`.
error: could not compile `xr-chaperone` (bin &quot;xr-chaperone&quot;) due to 2 previous errors</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- xr-chaperone

---

Error logs: `x86_64-darwin`

xr-chaperone
<pre>103 |     use libc::Elf64_Addr as ElfAddr;
    |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^ no `Elf64_Addr` in the root

   Compiling tracing-subscriber v0.3.22
error[E0425]: cannot find function `dlinfo` in crate `libc`
   --&gt; /nix/build/nix-12213-3422198853/xr-chaperone-0-unstable-2026-03-16-vendor/source-registry-0/libmonado-1.6.0/src/lib.rs:116:9
    |
116 |         libc::dlinfo(
    |               ^^^^^^ not found in `libc`

error[E0425]: cannot find value `RTLD_DI_LINKMAP` in crate `libc`
   --&gt; /nix/build/nix-12213-3422198853/xr-chaperone-0-unstable-2026-03-16-vendor/source-registry-0/libmonado-1.6.0/src/lib.rs:118:10
    |
118 |             libc::RTLD_DI_LINKMAP,
    |                   ^^^^^^^^^^^^^^^ not found in `libc`

Some errors have detailed explanations: E0425, E0432.
For more information about an error, try `rustc --explain E0425`.
error: could not compile `libmonado` (lib) due to 3 previous errors
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- xr-chaperone

---

Error logs: `aarch64-darwin`

xr-chaperone
<pre>    |
103 |     use libc::Elf64_Addr as ElfAddr;
    |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^ no `Elf64_Addr` in the root

error[E0425]: cannot find function `dlinfo` in crate `libc`
   --&gt; /nix/build/nix-8098-3596483442/xr-chaperone-0-unstable-2026-03-16-vendor/source-registry-0/libmonado-1.6.0/src/lib.rs:116:9
    |
116 |         libc::dlinfo(
    |               ^^^^^^ not found in `libc`

error[E0425]: cannot find value `RTLD_DI_LINKMAP` in crate `libc`
   --&gt; /nix/build/nix-8098-3596483442/xr-chaperone-0-unstable-2026-03-16-vendor/source-registry-0/libmonado-1.6.0/src/lib.rs:118:10
    |
118 |             libc::RTLD_DI_LINKMAP,
    |                   ^^^^^^^^^^^^^^^ not found in `libc`

Some errors have detailed explanations: E0425, E0432.
For more information about an error, try `rustc --explain E0425`.
error: could not compile `libmonado` (lib) due to 3 previous errors
warning: build failed, waiting for other jobs to finish...</pre>
