From: "awebeer256" <awebeer256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/networking: nixos-rebuild switch fails with useNetworkd
Date: Wed, 03 Sep 2025 18:35:02 +0000
Message-ID: <439934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439934
X-GitHub-Login: awebeer256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

If I enable `networking.useNetworkd` in my system configuration, then when I run `nixos-rebuild switch`, after printing `restarting sysinit-reactivation.target`, it will wait for a 2-minute (I think) timeout and then "fail" (kind of; see the bottom of the additional context section). Running `nixos-rebuild boot` and then rebooting behaves normally.

### Steps to reproduce

See above.

### Expected behaviour

nixos-rebuild switch would succeed.

### Screenshots

None

### Relevant log output

from journalctl -x
```console

Sep 03 12:45:39 r2nixos systemd-networkd-wait-online[1000]: Timeout occurred while waiting for network connectivity.
Sep 03 12:45:39 r2nixos systemd[1]: systemd-networkd-wait-online.service: Main process exited, code=exited, status=1/FAILURE
░░ Subject: Unit process exited
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ An ExecStart= process belonging to unit systemd-networkd-wait-online.service has exited.
░░ 
░░ The process' exit code is 'exited' and its exit status is 1.
Sep 03 12:45:39 r2nixos systemd[1]: systemd-networkd-wait-online.service: Failed with result 'exit-code'.
░░ Subject: Unit failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit systemd-networkd-wait-online.service has entered the 'failed' state with result 'exit-code'.
Sep 03 12:45:39 r2nixos systemd[1]: Failed to start Wait for Network to be Configured.
░░ Subject: A start job for unit systemd-networkd-wait-online.service has failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-networkd-wait-online.service has finished with a failure.
░░ 
░░ The job identifier is 144 and the job result is failed.
Sep 03 12:45:39 r2nixos systemd[1]: Reached target Network is Online.
░░ Subject: A start job for unit network-online.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit network-online.target has finished successfully.
░░ 
░░ The job identifier is 143.
Sep 03 12:45:40 r2nixos systemd[1]: Reached target Multi-User System.
░░ Subject: A start job for unit multi-user.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit multi-user.target has finished successfully.
░░ 
░░ The job identifier is 2.
Sep 03 12:45:40 r2nixos systemd[1]: Reached target Graphical Interface.
░░ Subject: A start job for unit graphical.target has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit graphical.target has finished successfully.
░░ 
░░ The job identifier is 1.
Sep 03 12:45:40 r2nixos systemd[1]: Starting Power Profiles daemon...
░░ Subject: A start job for unit power-profiles-daemon.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit power-profiles-daemon.service has begun execution.
░░ 
░░ The job identifier is 2209.
Sep 03 12:45:40 r2nixos systemd[1]: Started Power Profiles daemon.
░░ Subject: A start job for unit power-profiles-daemon.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit power-profiles-daemon.service has finished successfully.
░░ 
░░ The job identifier is 2209.
Sep 03 12:45:40 r2nixos systemd[1]: Startup finished in 13.395s (firmware) + 1.363s (loader) + 2.903s (kernel) + 2min 3.454s (userspace) = 2min 21.116s.
░░ Subject: System start-up is now complete
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ All system services necessary queued for starting at boot have been
░░ started. Note that this does not mean that the machine is now idle as services
░░ might still be busy with completing start-up.
░░ 
░░ Kernel start-up required 2903018 microseconds.
░░ 
░░ Initrd start-up required INITRD_USEC microseconds.
░░ 
░░ Userspace start-up required 123454785 microseconds.
```
### Additional context

I activated `useNetworkd` in the first place in a failed attempt to fix my Wi-Fi connection occasionally *and silently* stopping working. Disabling power saving on the network adapter didn't fix it either.

I'm also using `iwd`, for its ability to give preference weights to different Wi-Fi bands, because my computer is far enough away from the access point that that the 2.4GHz band is always much faster, and yet without this manual weighting it would still always connect to the 5GHz band.

`lspci` excerpt: `00:14.3 Network controller: Intel Corporation Cannon Lake PCH CNVi WiFi (rev 10)`.
`journalctl` boot log excerpt:
`kernel: Intel(R) Wireless WiFi driver for Linux`
`kernel: iwlwifi 0000:00:14.3: Detected Intel(R) Wireless-AC 9462`

At first, I was worried that this "failure" left my system in a broken half-updated state, so I would just reboot immediately when it happened (which was every time I tried). After looking again at the logs in the process of filing this issue, I'm now starting to think that this might actually be a *harmless* error (other than taking a long time). `systemd-networkd-wait-online.service` fails, but then `network-online.target` still succeeds. Does anyone know for sure?

### System metadata

fetching path input 'path:/nix/store/dij35qckkzfiqry7jrsq34qvc5xxp90q-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.44, NixOS, 25.05 (Warbler), 25.05.20250901.7c815e5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: <snip very long>
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/7xna18hv0w6h9nzkwm0ajd3f4bgnqbw1-lix-2.93.0/share`
\<snip channels because I use flakes\>

### Notify maintainers

@rnhmjoj (networking module)
@dtzWill (iwd)
@mweinelt (networkmanager, from blame)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/439934
