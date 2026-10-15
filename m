From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_cosh:_0.4.0_=E2=86=92_0.4.1;_vimPlugins.cosh:_i?= =?utf-8?q?nit_at_0.4.1?=
Date: Thu, 15 Oct 2026 23:15:58 +0000
Message-ID: <574272.c6204258838@nixpkgs.nixlore.dev>
In-Reply-To: <574272@nixpkgs.nixlore.dev>
References: <574272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574272#issuecomment-6204258838
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried the Vim plugin out. The syntax highlighting did not change with or without the plugin (`.ch` is used in C/C++ so the plugin probably doesn't override that)

Build logs for aarch64-darwin:

```
error[E0425]: cannot find value `EPOLL_CTL_ADD` in crate `libc`
  --> /nix/var/nix/builds/nix-96576-2189029165/cosh-0.4.1-vendor/source-registry-0/epoll-4.3.3/src/lib.rs:19:27
   |
19 |     EPOLL_CTL_ADD = libc::EPOLL_CTL_ADD,
   |                           ^^^^^^^^^^^^^ not found in `libc`
   |
help: consider importing this unit variant
   |
11 + use ControlOptions::EPOLL_CTL_ADD;
   |
help: if you import `EPOLL_CTL_ADD`, refer to it directly
   |
19 -     EPOLL_CTL_ADD = libc::EPOLL_CTL_ADD,
19 +     EPOLL_CTL_ADD = EPOLL_CTL_ADD,
   |

error[E0425]: cannot find value `EPOLL_CTL_MOD` in crate `libc`
  --> /nix/var/nix/builds/nix-96576-2189029165/cosh-0.4.1-vendor/source-registry-0/epoll-4.3.3/src/lib.rs:21:27
   |
21 |     EPOLL_CTL_MOD = libc::EPOLL_CTL_MOD,
   |                           ^^^^^^^^^^^^^ not found in `libc`
   |
help: consider importing this unit variant
   |
11 + use ControlOptions::EPOLL_CTL_MOD;
   |
help: if you import `EPOLL_CTL_MOD`, refer to it directly
   |
21 -     EPOLL_CTL_MOD = libc::EPOLL_CTL_MOD,
21 +     EPOLL_CTL_MOD = EPOLL_CTL_MOD,
   |

error[E0425]: cannot find value `EPOLL_CTL_DEL` in crate `libc`
  --> /nix/var/nix/builds/nix-96576-2189029165/cosh-0.4.1-vendor/source-registry-0/epoll-4.3.3/src/lib.rs:23:27
   |
23 |     EPOLL_CTL_DEL = libc::EPOLL_CTL_DEL,
   |                           ^^^^^^^^^^^^^ not found in `libc`
   |
help: consider importing this unit variant
   |
11 + use ControlOptions::EPOLL_CTL_DEL;
   |
help: if you import `EPOLL_CTL_DEL`, refer to it directly
   |
23 -     EPOLL_CTL_DEL = libc::EPOLL_CTL_DEL,
23 +     EPOLL_CTL_DEL = EPOLL_CTL_DEL,
   |

error[E0425]: cannot find value `EPOLLET` in crate `libc`
  --> /nix/var/nix/builds/nix-96576-2189029165/cosh-0.4.1-vendor/source-registry-0/epoll-4.3.3/src/lib.rs:33:36
   |
33 |         const EPOLLET      = libc::EPOLLET as u32;
   |                                    ^^^^^^^ not found in `libc`

error[E0425]: cannot find value `EPOLLIN` in crate `libc`
   --> /nix/var/nix/builds/nix-96576-2189029165/cosh-0.4.1-vendor/source-registry-0/epoll-4.3.3/src/lib.rs:35:36
    |
 35 |         const EPOLLIN      = libc::EPOLLIN as u32;
    |                                    ^^^^^^^
    |
   ::: /nix/var/nix/builds/nix-96576-2189029165/cosh-0.4.1-vendor/source-registry-0/libc-0.2.190/src/unix/bsd/mod.rs:412:1
    |
412 | pub const POLLIN: c_short = 0x1;
    | ------------------------- similarly named constant `POLLIN` defined here
    |
help: a constant with a similar name exists
    |
 35 -         const EPOLLIN      = libc::EPOLLIN as u32;
 35 +         const EPOLLIN      = libc::POLLIN as u32;
    |

error[E0425]: cannot find value `EPOLLERR` in crate `libc`
   --> /nix/var/nix/builds/nix-96576-2189029165/cosh-0.4.1-vendor/source-registry-0/epoll-4.3.3/src/lib.rs:39:36
    |
 39 |         const EPOLLERR     = libc::EPOLLERR as u32;
    |                                    ^^^^^^^^
    |
   ::: /nix/var/nix/builds/nix-96576-2189029165/cosh-0.4.1-vendor/source-registry-0/libc-0.2.190/src/unix/bsd/mod.rs:415:1
    |
415 | pub const POLLERR: c_short = 0x8;
    | -------------------------- similarly named constant `POLLERR` defined here
    |
help: a constant with a similar name exists
    |
 39 -         const EPOLLERR     = libc::EPOLLERR as u32;
 39 +         const EPOLLERR     = libc::POLLERR as u32;
    |

error[E0425]: cannot find value `EPOLLHUP` in crate `libc`
   --> /nix/var/nix/builds/nix-96576-2189029165/cosh-0.4.1-vendor/source-registry-0/epoll-4.3.3/src/lib.rs:47:36
    |
 47 |         const EPOLLHUP     = libc::EPOLLHUP as u32;
    |                                    ^^^^^^^^
    |
   ::: /nix/var/nix/builds/nix-96576-2189029165/cosh-0.4.1-vendor/source-registry-0/libc-0.2.190/src/unix/bsd/mod.rs:416:1
    |
416 | pub const POLLHUP: c_short = 0x10;
    | -------------------------- similarly named constant `POLLHUP` defined here
    |
help: a constant with a similar name exists
    |
 47 -         const EPOLLHUP     = libc::EPOLLHUP as u32;
 47 +         const EPOLLHUP     = libc::POLLHUP as u32;
    |

error[E0425]: cannot find value `EPOLLOUT` in crate `libc`
   --> /nix/var/nix/builds/nix-96576-2189029165/cosh-0.4.1-vendor/source-registry-0/epoll-4.3.3/src/lib.rs:49:36
    |
 49 |         const EPOLLOUT     = libc::EPOLLOUT as u32;
    |                                    ^^^^^^^^
    |
   ::: /nix/var/nix/builds/nix-96576-2189029165/cosh-0.4.1-vendor/source-registry-0/libc-0.2.190/src/unix/bsd/mod.rs:414:1
    |
414 | pub const POLLOUT: c_short = 0x4;
    | -------------------------- similarly named constant `POLLOUT` defined here
    |
help: a constant with a similar name exists
    |
 49 -         const EPOLLOUT     = libc::EPOLLOUT as u32;
 49 +         const EPOLLOUT     = libc::POLLOUT as u32;
    |

error[E0425]: cannot find value `EPOLLPRI` in crate `libc`
   --> /nix/var/nix/builds/nix-96576-2189029165/cosh-0.4.1-vendor/source-registry-0/epoll-4.3.3/src/lib.rs:51:36
    |
 51 |         const EPOLLPRI     = libc::EPOLLPRI as u32;
    |                                    ^^^^^^^^
    |
   ::: /nix/var/nix/builds/nix-96576-2189029165/cosh-0.4.1-vendor/source-registry-0/libc-0.2.190/src/unix/bsd/mod.rs:413:1
    |
413 | pub const POLLPRI: c_short = 0x2;
    | -------------------------- similarly named constant `POLLPRI` defined here
    |
help: a constant with a similar name exists
    |
 51 -         const EPOLLPRI     = libc::EPOLLPRI as u32;
 51 +         const EPOLLPRI     = libc::POLLPRI as u32;
    |

error[E0425]: cannot find value `EPOLLRDHUP` in crate `libc`
   --> /nix/var/nix/builds/nix-96576-2189029165/cosh-0.4.1-vendor/source-registry-0/epoll-4.3.3/src/lib.rs:56:36
    |
 56 |         const EPOLLRDHUP   = libc::EPOLLRDHUP as u32;
    |                                    ^^^^^^^^^^
    |
   ::: /nix/var/nix/builds/nix-96576-2189029165/cosh-0.4.1-vendor/source-registry-0/libc-0.2.190/src/unix/bsd/mod.rs:416:1
    |
416 | pub const POLLHUP: c_short = 0x10;
    | -------------------------- similarly named constant `POLLHUP` defined here
    |
help: a constant with a similar name exists
    |
 56 -         const EPOLLRDHUP   = libc::EPOLLRDHUP as u32;
 56 +         const EPOLLRDHUP   = libc::POLLHUP as u32;
    |

error[E0425]: cannot find value `EPOLLWAKEUP` in crate `libc`
  --> /nix/var/nix/builds/nix-96576-2189029165/cosh-0.4.1-vendor/source-registry-0/epoll-4.3.3/src/lib.rs:66:36
   |
66 |         const EPOLLWAKEUP  = libc::EPOLLWAKEUP as u32;
   |                                    ^^^^^^^^^^^ not found in `libc`

error[E0425]: cannot find value `EPOLLONESHOT` in crate `libc`
    --> /nix/var/nix/builds/nix-96576-2189029165/cosh-0.4.1-vendor/source-registry-0/epoll-4.3.3/src/lib.rs:73:36
     |
  73 |         const EPOLLONESHOT = libc::EPOLLONESHOT as u32;
     |                                    ^^^^^^^^^^^^
     |
    ::: /nix/var/nix/builds/nix-96576-2189029165/cosh-0.4.1-vendor/source-registry-0/libc-0.2.190/src/unix/bsd/apple/mod.rs:3440:1
     |
3440 | pub const EV_ONESHOT: u16 = 0x10;
     | ------------------------- similarly named constant `EV_ONESHOT` defined here
     |
help: a constant with a similar name exists
     |
  73 -         const EPOLLONESHOT = libc::EPOLLONESHOT as u32;
  73 +         const EPOLLONESHOT = libc::EV_ONESHOT as u32;
     |

error[E0425]: cannot find value `EPOLLEXCLUSIVE` in crate `libc`
   --> /nix/var/nix/builds/nix-96576-2189029165/cosh-0.4.1-vendor/source-registry-0/epoll-4.3.3/src/lib.rs:102:38
    |
102 |         const EPOLLEXCLUSIVE = libc::EPOLLEXCLUSIVE as u32;
    |                                      ^^^^^^^^^^^^^^ not found in `libc`

error[E0425]: cannot find value `EPOLL_CLOEXEC` in crate `libc`
    --> /nix/var/nix/builds/nix-96576-2189029165/cosh-0.4.1-vendor/source-registry-0/epoll-4.3.3/src/lib.rs:142:36
     |
 142 |     let flags = if cloexec { libc::EPOLL_CLOEXEC } else { 0 };
     |                                    ^^^^^^^^^^^^^
     |
    ::: /nix/var/nix/builds/nix-96576-2189029165/cosh-0.4.1-vendor/source-registry-0/libc-0.2.190/src/unix/bsd/apple/mod.rs:2298:1
     |
2298 | pub const O_CLOEXEC: c_int = 0x01000000;
     | -------------------------- similarly named constant `O_CLOEXEC` defined here
     |
help: a constant with a similar name exists
     |
 142 -     let flags = if cloexec { libc::EPOLL_CLOEXEC } else { 0 };
 142 +     let flags = if cloexec { libc::O_CLOEXEC } else { 0 };
     |

error[E0425]: cannot find function `epoll_create1` in crate `libc`
   --> /nix/var/nix/builds/nix-96576-2189029165/cosh-0.4.1-vendor/source-registry-0/epoll-4.3.3/src/lib.rs:143:24
    |
143 |     unsafe { cvt(libc::epoll_create1(flags)) }
    |                        ^^^^^^^^^^^^^ not found in `libc`

error[E0425]: cannot find type `epoll_event` in crate `libc`
   --> /nix/var/nix/builds/nix-96576-2189029165/cosh-0.4.1-vendor/source-registry-0/epoll-4.3.3/src/lib.rs:153:48
    |
153 |     let e = &mut event as *mut _ as *mut libc::epoll_event;
    |                                                ^^^^^^^^^^^ not found in `libc`

error[E0425]: cannot find function `epoll_ctl` in crate `libc`
   --> /nix/var/nix/builds/nix-96576-2189029165/cosh-0.4.1-vendor/source-registry-0/epoll-4.3.3/src/lib.rs:154:24
    |
154 |     unsafe { cvt(libc::epoll_ctl(epfd, op as i32, fd, e))? };
    |                        ^^^^^^^^^ not found in `libc`

error[E0425]: cannot find function `epoll_wait` in crate `libc`
   --> /nix/var/nix/builds/nix-96576-2189029165/cosh-0.4.1-vendor/source-registry-0/epoll-4.3.3/src/lib.rs:166:19
    |
166 |         cvt(libc::epoll_wait(
    |                   ^^^^^^^^^^ not found in `libc`

error[E0425]: cannot find type `epoll_event` in crate `libc`
   --> /nix/var/nix/builds/nix-96576-2189029165/cosh-0.4.1-vendor/source-registry-0/epoll-4.3.3/src/lib.rs:168:44
    |
168 |             buf.as_mut_ptr() as *mut libc::epoll_event,
    |                                            ^^^^^^^^^^^ not found in `libc`

For more information about this error, try `rustc --explain E0425`.
error: could not compile `epoll` (lib) due to 19 previous errors
warning: build failed, waiting for other jobs to finish...
```
