From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] relibc: init
Date: Wed, 15 Apr 2026 19:18:37 +0000
Message-ID: <475237.c4254799885@nixpkgs.nixlore.dev>
In-Reply-To: <475237@nixpkgs.nixlore.dev>
References: <475237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475237#issuecomment-4254799885
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Converting to draft as I am trying to resolve:
```
error[E0432]: unresolved import `core::ffi::VaListImpl`
 --> src/header/unistd/mod.rs:7:5
  |
7 |     ffi::VaListImpl,
  |     ^^^^^^^^^^^^^^^ no `VaListImpl` in `ffi`

warning: the feature `maybe_uninit_slice` has been stable since 1.93.0 and no longer requires an attribute to enable
  --> src/lib.rs:15:12
   |
15 | #![feature(maybe_uninit_slice)]
   |            ^^^^^^^^^^^^^^^^^^
   |
   = note: `#[warn(stable_features)]` on by default

warning: the feature `vec_into_raw_parts` has been stable since 1.93.0 and no longer requires an attribute to enable
  --> src/lib.rs:24:12
   |
24 | #![feature(vec_into_raw_parts)]
   |            ^^^^^^^^^^^^^^^^^^

error[E0599]: no method named `as_va_list` found for struct `VaList<'a>` in the current scope
  --> src/header/err/mod.rs:70:39
   |
70 |     err_exit(eval, code, fmt, va_list.as_va_list())
   |                                       ^^^^^^^^^^ method not found in `VaList<'_>`

error[E0599]: no method named `as_va_list` found for struct `VaList<'a>` in the current scope
  --> src/header/err/mod.rs:81:45
   |
81 |     err_exit(eval, Some(code), fmt, va_list.as_va_list())
   |                                             ^^^^^^^^^^ method not found in `VaList<'_>`

error[E0599]: no method named `as_va_list` found for struct `VaList<'a>` in the current scope
  --> src/header/err/mod.rs:92:39
   |
92 |     err_exit(eval, None, fmt, va_list.as_va_list())
   |                                       ^^^^^^^^^^ method not found in `VaList<'_>`

error[E0599]: no method named `as_va_list` found for struct `VaList<'a>` in the current scope
   --> src/header/err/mod.rs:101:40
    |
101 |     display_message(code, fmt, va_list.as_va_list());
    |                                        ^^^^^^^^^^ method not found in `VaList<'_>`

error[E0599]: no method named `as_va_list` found for struct `VaList<'a>` in the current scope
   --> src/header/err/mod.rs:109:46
    |
109 |     display_message(Some(code), fmt, va_list.as_va_list());
    |                                              ^^^^^^^^^^ method not found in `VaList<'_>`

error[E0599]: no method named `as_va_list` found for struct `VaList<'a>` in the current scope
   --> src/header/err/mod.rs:117:40
    |
117 |     display_message(None, fmt, va_list.as_va_list());
    |                                        ^^^^^^^^^^ method not found in `VaList<'_>`

error[E0599]: no method named `as_va_list` found for struct `VaList<'a>` in the current scope
    --> src/header/stdio/mod.rs:1397:46
     |
1397 |     unsafe { vfprintf(file, format, __valist.as_va_list()) }
     |                                              ^^^^^^^^^^ method not found in `VaList<'_>`

error[E0599]: no method named `as_va_list` found for struct `VaList<'a>` in the current scope
    --> src/header/stdio/mod.rs:1415:44
     |
1415 |     unsafe { vdprintf(fd, format, __valist.as_va_list()) }
     |                                            ^^^^^^^^^^ method not found in `VaList<'_>`

error[E0599]: no method named `as_va_list` found for struct `VaList<'a>` in the current scope
    --> src/header/stdio/mod.rs:1427:58
     |
1427 |     unsafe { vfprintf(&raw mut *stdout, format, __valist.as_va_list()) }
     |                                                          ^^^^^^^^^^ method not found in `VaList<'_>`

error[E0599]: no method named `as_va_list` found for struct `VaList<'a>` in the current scope
    --> src/header/stdio/mod.rs:1452:47
     |
1452 |     unsafe { vasprintf(strp, format, __valist.as_va_list()) }
     |                                               ^^^^^^^^^^ method not found in `VaList<'_>`

error[E0599]: no method named `as_va_list` found for struct `VaList<'a>` in the current scope
    --> src/header/stdio/mod.rs:1484:22
     |
1484 |             __valist.as_va_list(),
     |                      ^^^^^^^^^^ method not found in `VaList<'_>`

error[E0599]: no method named `as_va_list` found for struct `VaList<'a>` in the current scope
    --> src/header/stdio/mod.rs:1512:22
     |
1512 |             __valist.as_va_list(),
     |                      ^^^^^^^^^^ method not found in `VaList<'_>`

error[E0599]: no method named `as_va_list` found for struct `VaList<'a>` in the current scope
    --> src/header/stdio/mod.rs:1540:45
     |
1540 |     unsafe { vfscanf(file, format, __valist.as_va_list()) }
     |                                             ^^^^^^^^^^ method not found in `VaList<'_>`

error[E0599]: no method named `as_va_list` found for struct `VaList<'a>` in the current scope
    --> src/header/stdio/mod.rs:1552:56
     |
1552 |     unsafe { vfscanf(&raw mut *stdin, format, __valist.as_va_list()) }
     |                                                        ^^^^^^^^^^ method not found in `VaList<'_>`

error[E0599]: no method named `as_va_list` found for struct `VaList<'a>` in the current scope
    --> src/header/stdio/mod.rs:1575:56
     |
1575 |         scanf::scanf(s.into(), format.into(), __valist.as_va_list())
     |                                                        ^^^^^^^^^^ method not found in `VaList<'_>`

error[E0599]: no method named `as_va_list` found for struct `VaList<'a>` in the current scope
   --> src/header/sys_syslog/mod.rs:139:50
    |
139 |     unsafe { vsyslog(priority, message, __valist.as_va_list()) };
    |                                                  ^^^^^^^^^^ method not found in `VaList<'_>`

error[E0282]: type annotations needed
   --> src/header/unistd/mod.rs:279:36
    |
279 |         with_argv(__valist, arg0, |args, _remaining_va| {
    |                                    ^^^^
280 |             execv(path, args.as_ptr().cast())
    |                         ---- type must be known at this point
    |
help: consider giving this closure parameter an explicit type
    |
279 |         with_argv(__valist, arg0, |args: /* Type */, _remaining_va| {
    |                                        ++++++++++++

error[E0282]: type annotations needed
   --> src/header/unistd/mod.rs:293:42
    |
293 |         with_argv(__valist, arg0, |args, mut remaining_va| {
    |                                          ^^^^^^^^^^^^^^^^
294 |             let envp = remaining_va.arg::<*const *mut c_char>();
    |                        ------------ type must be known at this point
    |
help: consider giving this closure parameter an explicit type
    |
293 |         with_argv(__valist, arg0, |args, mut remaining_va: /* Type */| {
    |                                                          ++++++++++++

error[E0282]: type annotations needed
   --> src/header/unistd/mod.rs:293:36
    |
293 |         with_argv(__valist, arg0, |args, mut remaining_va| {
    |                                    ^^^^
294 |             let envp = remaining_va.arg::<*const *mut c_char>();
295 |             execve(path, args.as_ptr().cast(), envp)
    |                          ---- type must be known at this point
    |
help: consider giving this closure parameter an explicit type
    |
293 |         with_argv(__valist, arg0, |args: /* Type */, mut remaining_va| {
    |                                        ++++++++++++

error[E0282]: type annotations needed
   --> src/header/unistd/mod.rs:308:36
    |
308 |         with_argv(__valist, arg0, |args, _remaining_va| {
    |                                    ^^^^
309 |             execvp(file, args.as_ptr().cast())
    |                          ---- type must be known at this point
    |
help: consider giving this closure parameter an explicit type
    |
308 |         with_argv(__valist, arg0, |args: /* Type */, _remaining_va| {
    |                                        ++++++++++++

error[E0282]: type annotations needed
    --> src/header/unistd/mod.rs:1163:23
     |
1163 |         va.with_copy(|mut copy| {
     |                       ^^^^^^^^
1164 |             core::iter::from_fn(|| Some(copy.arg::<*const c_char>()))
     |                                         ---- type must be known at this point
     |
help: consider giving this closure parameter an explicit type
     |
1163 |         va.with_copy(|mut copy: /* Type */| {
     |                               ++++++++++++

error[E0282]: type annotations needed
    --> src/header/unistd/mod.rs:1165:28
     |
1165 |                 .position(|p| p.is_null())
     |                            ^  - type must be known at this point
     |
help: consider giving this closure parameter an explicit type
     |
1165 |                 .position(|p: /* Type */| p.is_null())
     |                             ++++++++++++

error[E0599]: no method named `as_va_list` found for struct `VaList<'a>` in the current scope
   --> src/header/wchar/mod.rs:186:48
    |
186 |     unsafe { vfwscanf(stream, format, __valist.as_va_list()) }
    |                                                ^^^^^^^^^^ method not found in `VaList<'_>`

error[E0599]: no method named `as_va_list` found for struct `VaList<'a>` in the current scope
   --> src/header/wchar/mod.rs:345:43
    |
345 |     unsafe { vswscanf(s, format, __valist.as_va_list()) }
    |                                           ^^^^^^^^^^ method not found in `VaList<'_>`

error[E0599]: no method named `as_va_list` found for struct `VaList<'a>` in the current scope
   --> src/header/wchar/mod.rs:399:49
    |
399 |     unsafe { vfwprintf(stream, format, __valist.as_va_list()) }
    |                                                 ^^^^^^^^^^ method not found in `VaList<'_>`

error[E0599]: no method named `as_va_list` found for struct `VaList<'a>` in the current scope
   --> src/header/wchar/mod.rs:411:59
    |
411 |     unsafe { vfwprintf(&raw mut *stdout, format, __valist.as_va_list()) }
    |                                                           ^^^^^^^^^^ method not found in `VaList<'_>`

error[E0599]: no method named `as_va_list` found for struct `VaList<'a>` in the current scope
   --> src/header/wchar/mod.rs:436:47
    |
436 |     unsafe { vswprintf(s, n, format, __valist.as_va_list()) }
    |                                               ^^^^^^^^^^ method not found in `VaList<'_>`

error[E0599]: no method named `as_va_list` found for struct `VaList<'a>` in the current scope
    --> src/header/wchar/mod.rs:1055:47
     |
1055 |     unsafe { vfwscanf(stdin, format, __valist.as_va_list()) }
     |                                               ^^^^^^^^^^ method not found in `VaList<'_>`

Some errors have detailed explanations: E0282, E0432, E0599.
For more information about an error, try `rustc --explain E0282`.
warning: `relibc` (lib) generated 2 warnings
error: could not compile `relibc` (lib) due to 29 previous errors; 2 warnings emitted
```
