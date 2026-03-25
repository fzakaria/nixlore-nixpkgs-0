From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapi-generator-cli: 7.18.0 -> 7.21.0
Date: Wed, 25 Mar 2026 23:37:37 +0000
Message-ID: <483728.c4130524294@nixpkgs.nixlore.dev>
In-Reply-To: <483728@nixpkgs.nixlore.dev>
References: <483728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483728#issuecomment-4130524294
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 483728 --additional-package openapi-generator-cli.passthru.tests`
Commit: `f88494e53da00b552e3d1a0631b665c8506a7b12`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- warpgate

  :white_check_mark: 6 packages built:

- authentik
- authentik-outposts.ldap
- authentik-outposts.proxy
- authentik-outposts.radius
- openapi-generator-cli
- openapi-generator-cli.passthru.tests.example

---
### `aarch64-linux`

  :x: 1 package failed to build:

- warpgate

  :white_check_mark: 6 packages built:

- authentik
- authentik-outposts.ldap
- authentik-outposts.proxy
- authentik-outposts.radius
- openapi-generator-cli
- openapi-generator-cli.passthru.tests.example

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- warpgate

  :white_check_mark: 2 packages built:

- openapi-generator-cli
- openapi-generator-cli.passthru.tests.example

---

Error logs: `x86_64-linux`

warpgate
<pre>   Compiling x509-parser v0.16.0
   Compiling warpgate-web v0.18.0 (/build/source/warpgate-web)
error: lifetime may not live long enough
   --&gt; /build/warpgate-0.18.0-vendor/source-registry-0/rsasl-2.2.0/src/context.rs:121:16
    |
120 | pub fn build_context&lt;&#x27;a, &#x27;b&gt;(provider: &amp;&#x27;a (dyn Provider&lt;&#x27;b&gt; + &#x27;a)) -&gt; &amp;&#x27;a Context&lt;&#x27;b&gt; {
    |                      -- lifetime `&#x27;a` defined here
121 |     unsafe { &amp;*(provider as *const dyn Provider as *const Context) }
    |                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ cast requires that `&#x27;a` must outlive `&#x27;static`
    |
note: raw pointer casts of trait objects cannot extend lifetimes
   --&gt; /build/warpgate-0.18.0-vendor/source-registry-0/rsasl-2.2.0/src/context.rs:121:16
    |
121 |     unsafe { &amp;*(provider as *const dyn Provider as *const Context) }
    |                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    = note: this was previously accepted by the compiler but was changed recently
    = help: see &lt;https://github.com/rust-lang/rust/issues/141402&gt; for more information

error: could not compile `rsasl` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>

---

Error logs: `aarch64-linux`

warpgate
<pre>   Compiling yaml-rust2 v0.10.2
   Compiling warpgate-database-protocols v0.18.0 (/build/source/warpgate-database-protocols)
error: lifetime may not live long enough
   --&gt; /build/warpgate-0.18.0-vendor/source-registry-0/rsasl-2.2.0/src/context.rs:121:16
    |
120 | pub fn build_context&lt;&#x27;a, &#x27;b&gt;(provider: &amp;&#x27;a (dyn Provider&lt;&#x27;b&gt; + &#x27;a)) -&gt; &amp;&#x27;a Context&lt;&#x27;b&gt; {
    |                      -- lifetime `&#x27;a` defined here
121 |     unsafe { &amp;*(provider as *const dyn Provider as *const Context) }
    |                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ cast requires that `&#x27;a` must outlive `&#x27;static`
    |
note: raw pointer casts of trait objects cannot extend lifetimes
   --&gt; /build/warpgate-0.18.0-vendor/source-registry-0/rsasl-2.2.0/src/context.rs:121:16
    |
121 |     unsafe { &amp;*(provider as *const dyn Provider as *const Context) }
    |                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    = note: this was previously accepted by the compiler but was changed recently
    = help: see &lt;https://github.com/rust-lang/rust/issues/141402&gt; for more information

error: could not compile `rsasl` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>

---

Error logs: `aarch64-darwin`

warpgate
<pre>   Compiling warpgate-database-protocols v0.18.0 (/nix/var/nix/builds/nix-20083-2655203470/source/warpgate-database-protocols)
   Compiling yasna v0.5.2
error: lifetime may not live long enough
   --&gt; /nix/var/nix/builds/nix-20083-2655203470/warpgate-0.18.0-vendor/source-registry-0/rsasl-2.2.0/src/context.rs:121:16
    |
120 | pub fn build_context&lt;&#x27;a, &#x27;b&gt;(provider: &amp;&#x27;a (dyn Provider&lt;&#x27;b&gt; + &#x27;a)) -&gt; &amp;&#x27;a Context&lt;&#x27;b&gt; {
    |                      -- lifetime `&#x27;a` defined here
121 |     unsafe { &amp;*(provider as *const dyn Provider as *const Context) }
    |                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ cast requires that `&#x27;a` must outlive `&#x27;static`
    |
note: raw pointer casts of trait objects cannot extend lifetimes
   --&gt; /nix/var/nix/builds/nix-20083-2655203470/warpgate-0.18.0-vendor/source-registry-0/rsasl-2.2.0/src/context.rs:121:16
    |
121 |     unsafe { &amp;*(provider as *const dyn Provider as *const Context) }
    |                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    = note: this was previously accepted by the compiler but was changed recently
    = help: see &lt;https://github.com/rust-lang/rust/issues/141402&gt; for more information

error: could not compile `rsasl` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>
