From: "ErrorNoInternet" <ErrorNoInternet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hyprland: set cap_sys_nice capability
Date: Wed, 08 Apr 2026 00:34:19 +0000
Message-ID: <507419.c4203033613@nixpkgs.nixlore.dev>
In-Reply-To: <507419@nixpkgs.nixlore.dev>
References: <507419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507419#issuecomment-4203033613
X-GitHub-Login: ErrorNoInternet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it seems like the issue is because the [wrapper program](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/wrappers/wrapper.c) puts the capabilities specified into the *ambient set*, which means that everything Hyprland runs will also inherit `CAP_SYS_NICE`. We don't see this with `kwin_wayland` because I assume `plasmashell` is the one doing the launching and `kwin_wayland` by itself doesn't have any children.

`CAP_SYS_NICE` on all processes already a massive issue (`renice -1` is now permitted by anyone), and the xdg-desktop-portal issue stems from how Linux will refuse to allow unprivileged processes (that don't have the exact same capabilities of another process) to read the procfs files of another process if it has capabilities set. xdg-desktop-portal tries to access the `/proc/<pid>/root` files of certain processes when you try to share your screen, and because basically every process the `CAP_SYS_NICE` capability set, the read fails.

Possible solutions I can think of right now:

- Make Hyprland drop `CAP_SYS_NICE` from the ambient set after `gainRealTime()`

- (cursed) second wrapper that `gainRealTime()`s for Hyprland and drops the capability before launching Hyprland

- Make Hyprland avoid `CAP_SYS_NICE` altogether and use rtkit (dbus) to give itself the policy. Not sure if this is optimal though, since rtkit could start after Hyprland in some cases

As far as I can tell, there is no simple way to fix this in the security wrapper itself. The inheritable set would only work if the Hyprland binary also has it, but that's in /nix/store.

Another discovery is that those who have `ulimit -r` > 0 (`pipewire` group gives you an `rtprio` of 95) can give themselves any policy with a static priority, e.g., `SCHED_RR` or `SCHED_FF`, so some people might already have Hyprland running at `SCHED_RR` (Chromium also likes to give itself a higher priority with this).

Potential patch?
```diff
diff --git a/src/init/initHelpers.cpp b/src/init/initHelpers.cpp
index f3911c04..a3b71755 100644
--- a/src/init/initHelpers.cpp
+++ b/src/init/initHelpers.cpp
@@ -1,3 +1,6 @@
+#include <linux/capability.h>
+#include <sys/prctl.h>
+
 #include "initHelpers.hpp"
 
 bool NInit::isSudo() {
@@ -21,6 +24,8 @@ void NInit::gainRealTime() {
         return;
     }
 
+    prctl(PR_CAP_AMBIENT, PR_CAP_AMBIENT_LOWER, CAP_SYS_NICE, 0, 0);
+
     pthread_atfork(nullptr, nullptr, []() {
         const struct sched_param param = {.sched_priority = 0};
         if (pthread_setschedparam(pthread_self(), SCHED_OTHER, &param))
```
