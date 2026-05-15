From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabby: 0.28.0 -> 0.32.0
Date: Fri, 15 May 2026 08:22:15 +0000
Message-ID: <485360.c4458194552@nixpkgs.nixlore.dev>
In-Reply-To: <485360@nixpkgs.nixlore.dev>
References: <485360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485360#issuecomment-4458194552
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This no longer builds due to rust change.
This is an upstream issue as their lockfile uses metrics 0.22.3 while 0.22.4 is patched for this.

We would need to add a patch to update that dependency so it at-least builds in nixpkgs.
```log
  Compiling lber v0.4.2
   Compiling cmake v0.1.50
   Compiling metrics v0.22.3
error[E0521]: borrowed data escapes outside of associated function
  --> /build/tabby-0.32.0-vendor/source-registry-0/metrics-0.22.3/src/recorder/mod.rs:77:9
   |
71 |       fn new(recorder: &dyn Recorder) -> Self {
   |              --------  - let's call the lifetime of this reference `'1`
   |              |
   |              `recorder` is a reference that is only valid in the associated function body
...
77 | /         LOCAL_RECORDER.with(|local_recorder| {
78 | |             local_recorder.set(Some(recorder_ptr));
79 | |         });
   | |          ^
   | |          |
   | |__________`recorder` escapes the associated function body here
   |            argument requires that `'1` must outlive `'static`
   |
note: raw pointer casts of trait objects cannot extend lifetimes
  --> /build/tabby-0.32.0-vendor/source-registry-0/metrics-0.22.3/src/recorder/mod.rs:75:60
   |
75 |         let recorder_ptr = unsafe { NonNull::new_unchecked(recorder as *const _ as *mut _) };
   |                                                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   = note: this was previously accepted by the compiler but was changed recently
   = help: see <https://github.com/rust-lang/rust/issues/141402> for more information

For more information about this error, try `rustc --explain E0521`.
error: could not compile `metrics` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
```
