From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: 4.6.1-stable -> 4.6.2-stable
Date: Thu, 02 Apr 2026 18:08:33 +0000
Message-ID: <506062.c4179569905@nixpkgs.nixlore.dev>
In-Reply-To: <506062@nixpkgs.nixlore.dev>
References: <506062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506062#issuecomment-4179569905
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506062`
Commit: `dbb6716c93732364ae58bd26f5cdd4c4d73eadd9`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- opengamepadui

  :white_check_mark: 15 packages built:

- find-billy
- godot
- godot-export-templates-bin
- godot-mono
- godot-mono.debug
- godot-mono.man
- godot.debug
- godot.man
- godotPackages.export-template
- godotPackages.export-template-mono
- godotPackages.export-template-mono.debug
- godotPackages.export-template.debug
- godotPackages.export-templates-mono-bin
- godsvg
- nixpkgs-manual

---

Error logs: `x86_64-linux`

opengamepadui
<pre>   --&gt; /build/cargo-deps-vendor/source-registry-0/godot-core-0.3.4/src/private.rs:339:36
    |
336 |     unsafe fn push_function(&amp;mut self, function: &amp;dyn Fn() -&gt; String) {
    |                                                  - let&#x27;s call the lifetime of this reference `&#x27;1`
...
339 |         let function = function as *const (dyn Fn() -&gt; String + &#x27;static);
    |                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ type annotation requires that `&#x27;1` must outlive `&#x27;static`
    |
note: raw pointer casts of trait objects cannot extend lifetimes
   --&gt; /build/cargo-deps-vendor/source-registry-0/godot-core-0.3.4/src/private.rs:339:24
    |
339 |         let function = function as *const (dyn Fn() -&gt; String + &#x27;static);
    |                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    = note: this was previously accepted by the compiler but was changed recently
    = help: see &lt;https://github.com/rust-lang/rust/issues/141402&gt; for more information

error: could not compile `godot-core` (lib) due to 1 previous error
make[1]: *** [Makefile:48: ../addons/core/bin/libopengamepadui-core.linux.template_debug.x86_64.so] Error 101
make[1]: Leaving directory &#x27;/build/source/extensions&#x27;
make: *** [Makefile:164: addons/core/bin/libopengamepadui-core.linux.template_release.x86_64.so] Error 2</pre>
