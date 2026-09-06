From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init phrog package and displayManager module
Date: Sun, 06 Sep 2026 18:19:45 +0000
Message-ID: <558022.rc3944851097@nixpkgs.nixlore.dev>
In-Reply-To: <558022.patch.b66898c24b18@nixpkgs.nixlore.dev>
References: <558022@nixpkgs.nixlore.dev> <558022.patch.b66898c24b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558022#discussion_r3944851097
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/phrog.nix b/nixos/tests/phrog.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +    with subtest("Log in as alice to river"):
> +      machine.send_chars("\n")
> +      machine.send_chars("alice\n")
> +      machine.sleep(1)
> +      machine.send_chars("foobar\n")
> +      machine.sleep(1)
> +      machine.wait_until_succeeds("pgrep -u alice river")

I'm struggling to get this test to pass. It gets stuck here. It doesn't seem like a flakiness issue, it consistently hangs 5/5 times. Maybe I'm just not being patient enough? 😅

The logs seems to suggest it's not too happy neither screen size nor graphics backend though.

Logs
```
vm-test-run-phrog> machine # [   14.094464] systemd[1]: Started User Manager for UID 998.
vm-test-run-phrog> machine # [   14.094845] systemd[872]: Run user-specific NixOS activation skipped, unmet condition check ConditionUser=!@system
vm-test-run-phrog> machine # [   14.095506] systemd[872]: Reached target Main User Target.
vm-test-run-phrog> machine # [   14.095892] systemd[872]: Startup finished in 180ms.
vm-test-run-phrog> machine # [   14.097208] systemd[1]: Started Session 1 of User greeter.
vm-test-run-phrog> machine # [   14.287764] phrog[884]: (phoc:886): phoc-wlroots-CRITICAL **: 18:12:26.236: [libseat] [libseat/backend/seatd.c:66] Could not connect to socket /run/seatd.sock: Permission denied
vm-test-run-phrog> machine # [   14.467456] phrog[884]: pci id for fd 13: 1234:1111, driver (null)
vm-test-run-phrog> machine # [   14.478799] phrog[884]: pci id for fd 14: 1234:1111, driver (null)
vm-test-run-phrog> machine # [   14.484287] phrog[884]: pci id for fd 15: 1234:1111, driver (null)
vm-test-run-phrog> machine # [   14.496276] phrog[884]: pci id for fd 14: 1234:1111, driver (null)
vm-test-run-phrog> machine # [   14.503483] phrog[884]: pci id for fd 15: 1234:1111, driver (null)
vm-test-run-phrog> machine # [   14.518973] phrog[884]: (phoc:886): phoc-wlroots-CRITICAL **: 18:12:26.467: [render/egl.c:334] Software rendering detected, please use the WLR_RENDERER_ALLOW_SOFTWARE environment variable to proceed
vm-test-run-phrog> machine # [   14.520695] phrog[884]: (phoc:886): phoc-wlroots-CRITICAL **: 18:12:26.469: [render/egl.c:611] Failed to initialize EGL context
vm-test-run-phrog> machine # [   14.521569] phrog[884]: (phoc:886): phoc-wlroots-CRITICAL **: 18:12:26.470: [render/gles2/renderer.c:499] Could not initialize EGL
vm-test-run-phrog> machine # [   14.704413] phrog[884]: (phoc:886): phoc-wlroots-CRITICAL **: 18:12:26.653: [render/vulkan/renderer.c:2540] Could not match drm and vulkan device
vm-test-run-phrog> machine # [   14.706130] phrog[884]: phoc-server-Message: 18:12:26.653: Linux dmabuf support unavailable
vm-test-run-phrog> machine: (finished: waiting for unit multi-user.target, in 15.15 seconds)
vm-test-run-phrog> machine # [   14.729333] phrog[884]: Running compositor on wayland display 'wayland-0'
vm-test-run-phrog> machine: waiting for success: pgrep -f 'phrog.*tty1'
vm-test-run-phrog> machine: (finished: waiting for success: pgrep -f 'phrog.*tty1', in 0.03 seconds)
vm-test-run-phrog> machine: making screenshot /nix/store/6wbkmpxjrf55f58bxb6q9pp3z142mqaa-vm-test-run-phrog/postboot.png
vm-test-run-phrog> machine: (finished: making screenshot /nix/store/6wbkmpxjrf55f58bxb6q9pp3z142mqaa-vm-test-run-phrog/postboot.png, in 0.04 seconds)
vm-test-run-phrog> subtest: Log in as alice to river
vm-test-run-phrog> machine: sending keys '\n'
vm-test-run-phrog> machine: (finished: sending keys '\n', in 0.01 seconds)
vm-test-run-phrog> machine: sending keys 'alice\n'
vm-test-run-phrog> machine: (finished: sending keys 'alice\n', in 0.06 seconds)
vm-test-run-phrog> ??? Warning (UserWarning): sleep(): The 'secs' argument is deprecated. Use 'duration' instead.
vm-test-run-phrog>     File "/nix/store/wqwvv2w9ih8r1f0lsa0h3fqf91nblq7g-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py", line 573
vm-test-run-phrog> machine: must succeed: sleep 1.0
vm-test-run-phrog> machine # [   14.950104] phrog[884]: phoc-output-Message: 18:12:26.898: Output 'Virtual-1' added ('Red Hat, Inc.'/'QEMU Monitor'/'(null)'), 320mm x 200mm
vm-test-run-phrog> machine # [   14.951593] phrog[884]: phoc-server-Message: 18:12:26.900: Enabling shell mode
vm-test-run-phrog> machine # [   15.087133] phrog[884]: phoc-server-Message: 18:12:27.035: Linux dmabuf support unavailable
vm-test-run-phrog> machine # [   15.101669] phrog[884]: Running compositor on wayland display 'wayland-1'
vm-test-run-phrog> machine # [   15.125452] phrog[884]: phoc-output-Message: 18:12:27.074: Output 'WL-1' has invalid physical size, using default scale
vm-test-run-phrog> machine # [   15.138169] phrog[884]: phoc-output-Message: 18:12:27.087: Output 'WL-1' added ('(null)'/'(null)'/'(null)'), 0mm x 0mm
vm-test-run-phrog> machine # [   15.290380] phrog[884]: ** (squeekboard:905): WARNING **: 18:12:27.239: No system layout present
vm-test-run-phrog> machine # [   15.298588] phrog[884]: ** (squeekboard:905): WARNING **: 18:12:27.247: Could not register to session manager: Cannot invoke method; proxy is for the well-known name org.gnome.SessionManager without an owner, and proxy was constructed with the G_DBUS_PROXY_FLAGS_DO_NOT_AUTO_START flag
vm-test-run-phrog> machine: (finished: must succeed: sleep 1.0, in 1.03 seconds)
vm-test-run-phrog> machine: sending keys 'foobar\n'
vm-test-run-phrog> machine: (finished: sending keys 'foobar\n', in 0.07 seconds)
vm-test-run-phrog> machine: must succeed: sleep 1.0
vm-test-run-phrog> machine: (finished: must succeed: sleep 1.0, in 1.02 seconds)
vm-test-run-phrog> machine: waiting for success: pgrep -u alice river
```
`machine.screenshot` at place of failure
https://github.com/user-attachments/assets/658378b2-01bd-4b26-9d09-67963b088fd6
