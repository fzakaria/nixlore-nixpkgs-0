From: "zeekisthename" <zeekisthename@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixos 26.05 mate desktop brightness control rule fails to disable authentication due to path mismatch
Date: Wed, 08 Jul 2026 17:00:43 +0000
Message-ID: <539672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539672
X-GitHub-Login: zeekisthename
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Desktop freezes, long delay for authentication prompt to appear.

``pidof mate-power-manager
1068

sudo strace -ff -e trace=execve -p 1068
strace: Process 1068 attached with 6 threads
strace: Process 29164 attached
[pid 29164] execve("/run/wrappers/bin/pkexec", ["pkexec", "/nix/store/fx229f6vl45i0vkf5mn99"..., "--set-brightness", "778"], 0x7ffee02faa48 /* 68 vars */) = 0
[pid 29164] execve("/nix/store/xs57ypi61nmprdr5xpg4z3cxdzz2j5nr-polkit-127-bin/bin/pkexec", ["/nix/store/xs57ypi61nmprdr5xpg4z"..., "/nix/store/fx229f6vl45i0vkf5mn99"..., "--set-brightness", "778"], 0x7ffdf743fa30 /* 67 vars */) = 0
strace: Process 29165 attached
strace: Process 29166 attached
strace: Process 29167 attached
[pid 29167] --- SIGRT_1 {si_signo=SIGRT_1, si_code=SI_TKILL, si_pid=29164, si_uid=1000} ---
[pid 29166] --- SIGRT_1 {si_signo=SIGRT_1, si_code=SI_TKILL, si_pid=29164, si_uid=1000} ---
[pid 29165] --- SIGRT_1 {si_signo=SIGRT_1, si_code=SI_TKILL, si_pid=29164, si_uid=1000} ---
[pid 29167] --- SIGRT_1 {si_signo=SIGRT_1, si_code=SI_TKILL, si_pid=29164, si_uid=1000} ---
[pid 29166] --- SIGRT_1 {si_signo=SIGRT_1, si_code=SI_TKILL, si_pid=29164, si_uid=1000} ---
[pid 29165] --- SIGRT_1 {si_signo=SIGRT_1, si_code=SI_TKILL, si_pid=29164, si_uid=1000} ---
[pid 29167] --- SIGRT_1 {si_signo=SIGRT_1, si_code=SI_TKILL, si_pid=29164, si_uid=1000} ---
[pid 29166] --- SIGRT_1 {si_signo=SIGRT_1, si_code=SI_TKILL, si_pid=29164, si_uid=1000} ---
[pid 29165] --- SIGRT_1 {si_signo=SIGRT_1, si_code=SI_TKILL, si_pid=29164, si_uid=1000} ---
[pid 29167] --- SIGRT_1 {si_signo=SIGRT_1, si_code=SI_TKILL, si_pid=29164, si_uid=1000} ---
[pid 29166] --- SIGRT_1 {si_signo=SIGRT_1, si_code=SI_TKILL, si_pid=29164, si_uid=1000} ---
[pid 29165] --- SIGRT_1 {si_signo=SIGRT_1, si_code=SI_TKILL, si_pid=29164, si_uid=1000} ---
[pid 29164] execve("/nix/store/fx229f6vl45i0vkf5mn99ixzkwmf943q-mate-power-manager-1.28.1/bin/mate-power-backlight-helper", ["/nix/store/fx229f6vl45i0vkf5mn99"..., "--set-brightness", "778"], 0x57ddc6e75330 /* 33 vars */ <unfinished ...>
[pid 29167] +++ exited with 0 +++
[pid 29166] +++ exited with 0 +++
[pid 29165] +++ exited with 0 +++
[pid 29164] <... execve resumed>)       = 0
[pid 29164] +++ exited with 0 +++
[pid  1068] --- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=29164, si_uid=0, si_status=0, si_utime=1 /* 0.01 s */, si_stime=2 /* 0.02 s */} ---
---------------------------
the executable path in the trace is:

/nix/store/fx229f6vl45i0vkf5mn99ixzkwmf943q-mate-power-manager-1.28.1/bin/mate-power-backlight-helper

path is /bin/, not the /sbin/ path from the policy file.

policy file has:

org.freedesktop.policykit.exec.path ->
/nix/store/.../sbin/mate-power-backlight-helper
----------------------------
note:

grep -n -A5 -B5 "exec.path" \
/run/current-system/sw/share/polkit-1/actions/org.mate.power.policy
19-    <defaults>
20-      <allow_any>no</allow_any>
21-      <allow_inactive>no</allow_inactive>
22-      <allow_active>yes</allow_active>
23-    </defaults>
24:    <annotate key="org.freedesktop.policykit.exec.path">/nix/store/fx229f6vl45i0vkf5mn99ixzkwmf943q-mate-power-manager-1.28.1/sbin/mate-power-backlight-helper</annotate>
25-  </action>
26-</policyconfig>
---------------------------
but MATE is running:

/nix/store/.../bin/mate-power-backlight-helper
---------------------------
MATE Power Manager 1.28.1 launches the helper from /bin, while the shipped polkit action references /sbin, so the intended policy action is never used.
---------------------------
summary:

The authentication prompt was not caused by the original MATE polkit rule:

action.id == "org.mate.power.backlight-helper"

That rule was correct, but not being used.

sequence of events:

MATE Power Manager received the brightness change request.

It launched:

/run/wrappers/bin/pkexec \
  /nix/store/...-mate-power-manager-1.28.1/bin/mate-power-backlight-helper \
  --set-brightness <value>

pkexec requested the generic polkit action:

org.freedesktop.policykit.exec

not

org.mate.power.backlight-helper

org.freedesktop.policykit.exec normally requires authentication, so the desktop seemed frozen while waiting for the authentication agent.

The new rule works because it grants permission only when the generic pkexec action is being used for the MATE backlight helper executable:

program.indexOf("/mate-power-backlight-helper") != -1

It does not broadly allow arbitrary pkexec commands.
----------------------------
configuration.nix workaround:

polkit.addRule(function(action, subject) {
    var program = action.lookup("program");

    if (
      action.id == "org.freedesktop.policykit.exec" &&
      program &&
      program.indexOf("/mate-power-backlight-helper") != -1 &&
      subject.isInGroup("wheel")
    ) {
      return polkit.Result.YES;
    }

    return polkit.Result.NOT_HANDLED;
  });

---
GitHub: https://github.com/NixOS/nixpkgs/issues/539672
