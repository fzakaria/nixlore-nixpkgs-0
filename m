From: "Occhioverde" <Occhioverde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cosmic: `assertion 'GDK_IS_WAYLAND_DISPLAY (display)' failed` on Chromium and Electron apps
Date: Sun, 07 Sep 2025 13:41:33 +0000
Message-ID: <439294.c3263786111@nixpkgs.nixlore.dev>
In-Reply-To: <439294@nixpkgs.nixlore.dev>
References: <439294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439294#issuecomment-3263786111
X-GitHub-Login: Occhioverde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it can be useful, I just noticed that SweetHome3D has the same problem even if it isn't based on Chromium; launching it without unsetting `GTM_IM_MODULE` yields:

```
(java:17307): Gdk-CRITICAL **: 15:26:36.743: gdk_wayland_display_get_wl_display: assertion 'GDK_IS_WAYLAND_DISPLAY (display)' failed
#
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGSEGV (0xb) at pc=0x00007fc3ffb37750, pid=17307, tid=17309
#
# JRE version: OpenJDK Runtime Environment (21.0.7+6) (build 21.0.7+6-nixos)
# Java VM: OpenJDK 64-Bit Server VM (21.0.7+6-nixos, mixed mode, sharing, tiered, compressed oops, compressed class ptrs, g1 gc, linux-amd64)
# Problematic frame:
# C  [libwayland-client.so.0+0x8750]  wl_proxy_get_version+0x0
#
# Core dump will be written. Default location: Core dumps may be processed with "/nix/store/xfrvwv9jabaq55q60162n1qsa4s1azdb-systemd/lib/systemd/systemd-coredump %P %u %g %s %t %c %h %d %F" (or dumping to /home/rsacchetto/core.17307)
#
# An error report file with more information is saved as:
# /home/rsacchetto/hs_err_pid17307.log
#
# If you would like to submit a bug report, please visit:
#   https://bugreport.java.com/bugreport/crash.jsp
# The crash happened outside the Java Virtual Machine in native code.
# See problematic frame for where to report the bug.
#
```

Here is the mentioned report: [hs_err_pid17307.log](https://github.com/user-attachments/files/22196863/hs_err_pid17307.log).
