From: "JacoMalan1" <JacoMalan1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kworker hangs on Ryzen 7 7730U
Date: Sat, 06 Sep 2025 19:03:05 +0000
Message-ID: <440740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440740
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently started having issues where my laptop freezes. As this is happening, neither the CPU, nor the RAM are used up at all. CPU is usually below 10%, and ram around 20%.

I don't really know what's happening, so I'll post the relevant journal logs.
```
Sep 06 20:45:59 django kernel: [drm:amdgpu_job_submit [amdgpu]] *ERROR* Trying to push to a killed entity
Sep 06 20:45:59 django kernel: [drm:amdgpu_job_submit [amdgpu]] *ERROR* Trying to push to a killed entity
Sep 06 20:46:05 django unix_chkpwd[15255]: password check failed for user (jacom)
Sep 06 20:46:05 django hyprlock[15162]: pam_unix(hyprlock:auth): authentication failure; logname=jacom uid=1000 euid=1000 tty= ruser= rhost=  user=jacom
Sep 06 20:46:07 django hypridle[2074]: [LOG] Wayland session got unlocked
Sep 06 20:46:07 django hypridle[2074]: [LOG] Inhibited sleep with fd 10
Sep 06 20:46:07 django hypridle[2074]: [LOG] Executing
Sep 06 20:46:07 django hypridle[2074]: [LOG] Process Created with pid 15264
Sep 06 20:46:07 django hypridle[15162]: Vector2D: x: 1920, y: 1080] and pixel [Vector2D: x: 2880, y: 1620]
Sep 06 20:46:07 django hypridle[15162]: [LOG] onLockLocked called
Sep 06 20:46:07 django hypridle[15162]: [LOG] Authenticating
Sep 06 20:46:07 django hypridle[15162]: [LOG] PAM_PROMPT: Password:
Sep 06 20:46:07 django hypridle[15162]: [LOG] PAM_PROMPT: Please enter the PIN:
Sep 06 20:46:07 django hypridle[15162]: [ERR] auth: Authentication failed for hyprlock
Sep 06 20:46:07 django hypridle[15162]: [LOG] Failed attempts: 1
Sep 06 20:46:07 django hypridle[15162]: [LOG] Authenticating
Sep 06 20:46:07 django hypridle[15162]: [LOG] PAM_PROMPT: Password:
Sep 06 20:46:07 django hypridle[15162]: [LOG] PAM_PROMPT: Please enter the PIN:
Sep 06 20:46:07 django hypridle[15162]: [LOG] auth: authenticated for hyprlock
Sep 06 20:46:07 django hypridle[15162]: [LOG] Unlocking session
Sep 06 20:46:07 django hypridle[15162]: [LOG] Unlocked, exiting!
Sep 06 20:46:07 django hypridle[15162]: [LOG] Reached the end, exiting
Sep 06 20:46:20 django mongod[1588]: {"t":{"$date":"2025-09-06T20:46:20.951+02:00"},"s":"I",  "c":"WTCHKPT",  "id":22430,   "ctx":"Checkpointer","msg":"WiredTiger message","att>
Sep 06 20:47:20 django mongod[1588]: {"t":{"$date":"2025-09-06T20:47:20.967+02:00"},"s":"I",  "c":"WTCHKPT",  "id":22430,   "ctx":"Checkpointer","msg":"WiredTiger message","att>
Sep 06 20:48:08 django kernel: INFO: task kworker/u65:7:14799 blocked for more than 122 seconds.
Sep 06 20:48:08 django kernel:       Tainted: G           O       6.12.44 #1-NixOS
Sep 06 20:48:08 django kernel: "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
Sep 06 20:48:08 django kernel: task:kworker/u65:7   state:D stack:0     pid:14799 tgid:14799 ppid:2      flags:0x00004000
Sep 06 20:48:08 django kernel: Workqueue: ttm ttm_bo_delayed_delete [ttm]
Sep 06 20:48:08 django kernel: Call Trace:
Sep 06 20:48:08 django kernel:  <TASK>
Sep 06 20:48:08 django kernel:  __schedule+0x426/0x12d0
Sep 06 20:48:08 django kernel:  schedule+0x27/0xf0
Sep 06 20:48:08 django kernel:  schedule_timeout+0x137/0x170
Sep 06 20:48:08 django kernel:  dma_fence_default_wait+0x1ed/0x260
Sep 06 20:48:08 django kernel:  ? __pfx_dma_fence_default_wait_cb+0x10/0x10
Sep 06 20:48:08 django kernel:  dma_fence_wait_timeout+0x10e/0x140
Sep 06 20:48:08 django kernel:  dma_resv_wait_timeout+0xc2/0x1e0
Sep 06 20:48:08 django kernel:  ttm_bo_delayed_delete+0x2a/0x90 [ttm]
Sep 06 20:48:08 django kernel:  process_one_work+0x18d/0x350
Sep 06 20:48:08 django kernel:  worker_thread+0x234/0x360
Sep 06 20:48:08 django kernel:  ? __pfx_worker_thread+0x10/0x10
Sep 06 20:48:08 django kernel:  kthread+0xd0/0x100
Sep 06 20:48:08 django kernel:  ? __pfx_kthread+0x10/0x10
Sep 06 20:48:08 django kernel:  ret_from_fork+0x34/0x50
Sep 06 20:48:08 django kernel:  ? __pfx_kthread+0x10/0x10
Sep 06 20:48:08 django kernel:  ret_from_fork_asm+0x1a/0x30
Sep 06 20:48:08 django kernel:  </TASK>
```
`uname -a`
```
Linux django 6.12.44 #1-NixOS SMP PREEMPT_DYNAMIC Thu Aug 28 14:31:16 UTC 2025 x86_64 GNU/Linux
```
It's possible that this is an upstream kernel bug, but I thought I'd start here and see if anyone know what's going on.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/440740
