From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/espanso: service requires restart after login
Date: Thu, 20 Nov 2025 22:48:13 +0000
Message-ID: <463578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463578
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After a fresh reboot or login, espanso fails. After `systemctl --user espanso restart` it works fine.

### Steps to reproduce

1. reboot and log in
2. type in one of your espanso triggers, note that nothing happens
3. `systemctl --user restart espanso`
4. repeat step 2 and note that it works

### Expected behaviour

Espanso should work after a reboot or a new login

### Screenshots

_No response_

### Relevant log output

Failed startup logs:

```console
Nov 20 16:40:02 nixicon systemd[2028]: Started Espanso daemon.
Nov 20 16:40:02 nixicon espanso[2421]: 16:40:02 [daemon(2421)] [INFO] reading configs from: "/home/n8henrie/.config/espanso"
Nov 20 16:40:02 nixicon espanso[2421]: 16:40:02 [daemon(2421)] [INFO] reading packages from: "/home/n8henrie/.config/espanso/match/packages"
Nov 20 16:40:02 nixicon espanso[2421]: 16:40:02 [daemon(2421)] [INFO] using runtime dir: "/home/n8henrie/.cache/espanso"
Nov 20 16:40:02 nixicon espanso[2421]: 16:40:02 [daemon(2421)] [INFO] system info: NixOS v25.11 - kernel: 6.14.8-asahi
Nov 20 16:40:02 nixicon espanso[2421]: 16:40:02 [daemon(2421)] [INFO] kdotool missing or not available for the current wayland DE.
Nov 20 16:40:02 nixicon espanso[2421]: 16:40:02 [daemon(2421)] [WARN] keyboard layout watcher couldn't determine active layout.
Nov 20 16:40:02 nixicon espanso[2421]: 16:40:02 [daemon(2421)] [INFO] watching for changes in path: /home/n8henrie/.config/espanso
Nov 20 16:40:02 nixicon espanso[2421]: 16:40:02 [daemon(2421)] [INFO] espanso version: 2.3.0
Nov 20 16:40:02 nixicon espanso[2421]: 16:40:02 [daemon(2421)] [INFO] spawning the worker process...
Nov 20 16:40:02 nixicon espanso[2421]: 16:40:02 [daemon(2421)] [INFO] binded to IPC unix socket: /home/n8henrie/.cache/espanso/espansodaemonv2.sock
Nov 20 16:40:02 nixicon espanso[2582]: 16:40:02 [worker(2582)] [INFO] reading configs from: "/home/n8henrie/.config/espanso"
Nov 20 16:40:02 nixicon espanso[2582]: 16:40:02 [worker(2582)] [INFO] reading packages from: "/home/n8henrie/.config/espanso/match/packages"
Nov 20 16:40:02 nixicon espanso[2582]: 16:40:02 [worker(2582)] [INFO] using runtime dir: "/home/n8henrie/.cache/espanso"
Nov 20 16:40:02 nixicon espanso[2582]: 16:40:02 [worker(2582)] [INFO] system info: NixOS v25.11 - kernel: 6.14.8-asahi
Nov 20 16:40:02 nixicon espanso[2582]: 16:40:02 [worker(2582)] [INFO] kdotool missing or not available for the current wayland DE.
Nov 20 16:40:02 nixicon espanso[2582]: 16:40:02 [worker(2582)] [INFO] no appropriate WaylandAppInfoProvider found for current DE/WM
Nov 20 16:40:02 nixicon espanso[2582]: 16:40:02 [worker(2582)] [WARN] unable to determine keyboard layout automatically, please explicitly specify it in the configuration.
Nov 20 16:40:02 nixicon espanso[2582]: 16:40:02 [worker(2582)] [INFO] using EVDEVSource
Nov 20 16:40:02 nixicon espanso[2582]: 16:40:02 [worker(2582)] [INFO] binded to IPC unix socket: /home/n8henrie/.cache/espanso/espansoworkerv2.sock
Nov 20 16:40:02 nixicon espanso[2582]: 16:40:02 [worker(2582)] [INFO] monitoring the status of the daemon process
Nov 20 16:40:02 nixicon espanso[2582]: 16:40:02 [worker(2582)] [INFO] Querying modifier status...
Nov 20 16:40:02 nixicon espanso[2582]: 16:40:02 [worker(2582)] [ERROR] thread 'detect thread' panicked at 'called `Result::unwrap()` on an `Err` value: NoCompositor': espanso-detect/src/evdev/sync/wayland.rs:42
Nov 20 16:40:03 nixicon espanso[2582]: 16:40:03 [worker(2582)] [ERROR] thread 'engine thread' panicked at 'unable to receive from the init_rx channel: RecvError': espanso/src/cli/worker/engine/funnel/mod.rs:124
Nov 20 16:40:03 nixicon espanso[2582]: 16:40:03 [worker(2582)] [ERROR] Unable to block the LinuxEventLoop: receiving on an empty and disconnected channel
Nov 20 16:40:03 nixicon espanso[2582]: 16:40:03 [worker(2582)] [ERROR] thread 'main' panicked at 'unable to run main eventloop: receiving on an empty and disconnected channel': espanso/src/cli/worker/mod.rs:153
Nov 20 16:40:03 nixicon espanso[2421]: 16:40:03 [daemon(2421)] [ERROR] received unexpected exit code from worker 101, exiting
Nov 20 16:40:03 nixicon systemd[2028]: espanso.service: Main process exited, code=exited, status=101/n/a
Nov 20 16:40:03 nixicon systemd[2028]: espanso.service: Failed with result 'exit-code'.
Nov 20 16:40:03 nixicon systemd[2028]: espanso.service: Scheduled restart job, restart counter is at 1.
Nov 20 16:40:03 nixicon systemd[2028]: Started Espanso daemon.
Nov 20 16:40:03 nixicon espanso[2639]: 16:40:03 [daemon(2639)] [INFO] reading configs from: "/home/n8henrie/.config/espanso"
Nov 20 16:40:03 nixicon espanso[2639]: 16:40:03 [daemon(2639)] [INFO] reading packages from: "/home/n8henrie/.config/espanso/match/packages"
Nov 20 16:40:03 nixicon espanso[2639]: 16:40:03 [daemon(2639)] [INFO] using runtime dir: "/home/n8henrie/.cache/espanso"
Nov 20 16:40:03 nixicon espanso[2639]: 16:40:03 [daemon(2639)] [INFO] system info: NixOS v25.11 - kernel: 6.14.8-asahi
Nov 20 16:40:03 nixicon espanso[2639]: 16:40:03 [daemon(2639)] [INFO] kdotool missing or not available for the current wayland DE.
Nov 20 16:40:03 nixicon espanso[2639]: 16:40:03 [daemon(2639)] [WARN] keyboard layout watcher couldn't determine active layout.
Nov 20 16:40:03 nixicon espanso[2639]: 16:40:03 [daemon(2639)] [INFO] watching for changes in path: /home/n8henrie/.config/espanso
Nov 20 16:40:03 nixicon espanso[2639]: 16:40:03 [daemon(2639)] [INFO] espanso version: 2.3.0
Nov 20 16:40:03 nixicon espanso[2639]: 16:40:03 [daemon(2639)] [INFO] spawning the worker process...
Nov 20 16:40:03 nixicon espanso[2639]: 16:40:03 [daemon(2639)] [INFO] binded to IPC unix socket: /home/n8henrie/.cache/espanso/espansodaemonv2.sock
Nov 20 16:40:03 nixicon espanso[2646]: 16:40:03 [worker(2646)] [INFO] reading configs from: "/home/n8henrie/.config/espanso"
Nov 20 16:40:03 nixicon espanso[2646]: 16:40:03 [worker(2646)] [INFO] reading packages from: "/home/n8henrie/.config/espanso/match/packages"
Nov 20 16:40:03 nixicon espanso[2646]: 16:40:03 [worker(2646)] [INFO] using runtime dir: "/home/n8henrie/.cache/espanso"
Nov 20 16:40:03 nixicon espanso[2646]: 16:40:03 [worker(2646)] [INFO] system info: NixOS v25.11 - kernel: 6.14.8-asahi
Nov 20 16:40:03 nixicon espanso[2646]: 16:40:03 [worker(2646)] [INFO] kdotool missing or not available for the current wayland DE.
Nov 20 16:40:03 nixicon espanso[2646]: 16:40:03 [worker(2646)] [INFO] no appropriate WaylandAppInfoProvider found for current DE/WM
Nov 20 16:40:03 nixicon espanso[2646]: 16:40:03 [worker(2646)] [WARN] unable to determine keyboard layout automatically, please explicitly specify it in the configuration.
Nov 20 16:40:03 nixicon espanso[2646]: 16:40:03 [worker(2646)] [INFO] using EVDEVSource
Nov 20 16:40:03 nixicon espanso[2646]: 16:40:03 [worker(2646)] [INFO] binded to IPC unix socket: /home/n8henrie/.cache/espanso/espansoworkerv2.sock
Nov 20 16:40:03 nixicon espanso[2646]: 16:40:03 [worker(2646)] [INFO] monitoring the status of the daemon process
Nov 20 16:40:03 nixicon espanso[2646]: 16:40:03 [worker(2646)] [INFO] Querying modifier status...
Nov 20 16:40:03 nixicon espanso[2646]: 16:40:03 [worker(2646)] [ERROR] thread 'detect thread' panicked at 'called `Result::unwrap()` on an `Err` value: NoCompositor': espanso-detect/src/evdev/sync/wayland.rs:42
Nov 20 16:40:03 nixicon espanso[2646]: 16:40:03 [worker(2646)] [ERROR] thread 'engine thread' panicked at 'unable to receive from the init_rx channel: RecvError': espanso/src/cli/worker/engine/funnel/mod.rs:124
Nov 20 16:40:03 nixicon espanso[2646]: 16:40:03 [worker(2646)] [ERROR] Unable to block the LinuxEventLoop: receiving on an empty and disconnected channel
Nov 20 16:40:03 nixicon espanso[2646]: 16:40:03 [worker(2646)] [ERROR] thread 'main' panicked at 'unable to run main eventloop: receiving on an empty and disconnected channel': espanso/src/cli/worker/mod.rs:153
Nov 20 16:40:03 nixicon espanso[2639]: 16:40:03 [daemon(2639)] [ERROR] received unexpected exit code from worker 101, exiting
Nov 20 16:40:03 nixicon systemd[2028]: espanso.service: Main process exited, code=exited, status=101/n/a
Nov 20 16:40:03 nixicon systemd[2028]: espanso.service: Failed with result 'exit-code'.
Nov 20 16:40:03 nixicon systemd[2028]: espanso.service: Scheduled restart job, restart counter is at 2.
Nov 20 16:40:03 nixicon systemd[2028]: Started Espanso daemon.
Nov 20 16:40:03 nixicon espanso[2679]: 16:40:03 [daemon(2679)] [INFO] reading configs from: "/home/n8henrie/.config/espanso"
Nov 20 16:40:03 nixicon espanso[2679]: 16:40:03 [daemon(2679)] [INFO] reading packages from: "/home/n8henrie/.config/espanso/match/packages"
Nov 20 16:40:03 nixicon espanso[2679]: 16:40:03 [daemon(2679)] [INFO] using runtime dir: "/home/n8henrie/.cache/espanso"
Nov 20 16:40:03 nixicon espanso[2679]: 16:40:03 [daemon(2679)] [INFO] system info: NixOS v25.11 - kernel: 6.14.8-asahi
Nov 20 16:40:03 nixicon espanso[2679]: 16:40:03 [daemon(2679)] [INFO] kdotool missing or not available for the current wayland DE.
Nov 20 16:40:03 nixicon espanso[2679]: 16:40:03 [daemon(2679)] [WARN] keyboard layout watcher couldn't determine active layout.
Nov 20 16:40:03 nixicon espanso[2679]: 16:40:03 [daemon(2679)] [INFO] watching for changes in path: /home/n8henrie/.config/espanso
Nov 20 16:40:03 nixicon espanso[2679]: 16:40:03 [daemon(2679)] [INFO] espanso version: 2.3.0
Nov 20 16:40:03 nixicon espanso[2679]: 16:40:03 [daemon(2679)] [INFO] spawning the worker process...
Nov 20 16:40:03 nixicon espanso[2679]: 16:40:03 [daemon(2679)] [INFO] binded to IPC unix socket: /home/n8henrie/.cache/espanso/espansodaemonv2.sock
Nov 20 16:40:03 nixicon espanso[2693]: 16:40:03 [worker(2693)] [INFO] reading configs from: "/home/n8henrie/.config/espanso"
Nov 20 16:40:03 nixicon espanso[2693]: 16:40:03 [worker(2693)] [INFO] reading packages from: "/home/n8henrie/.config/espanso/match/packages"
Nov 20 16:40:03 nixicon espanso[2693]: 16:40:03 [worker(2693)] [INFO] using runtime dir: "/home/n8henrie/.cache/espanso"
Nov 20 16:40:03 nixicon espanso[2693]: 16:40:03 [worker(2693)] [INFO] system info: NixOS v25.11 - kernel: 6.14.8-asahi
Nov 20 16:40:03 nixicon espanso[2693]: 16:40:03 [worker(2693)] [INFO] kdotool missing or not available for the current wayland DE.
Nov 20 16:40:03 nixicon espanso[2693]: 16:40:03 [worker(2693)] [INFO] binded to IPC unix socket: /home/n8henrie/.cache/espanso/espansoworkerv2.sock
Nov 20 16:40:03 nixicon espanso[2693]: 16:40:03 [worker(2693)] [INFO] no appropriate WaylandAppInfoProvider found for current DE/WM
Nov 20 16:40:03 nixicon espanso[2693]: 16:40:03 [worker(2693)] [INFO] monitoring the status of the daemon process
Nov 20 16:40:03 nixicon espanso[2693]: 16:40:03 [worker(2693)] [WARN] unable to determine keyboard layout automatically, please explicitly specify it in the configuration.
Nov 20 16:40:03 nixicon espanso[2693]: 16:40:03 [worker(2693)] [INFO] using EVDEVSource
Nov 20 16:40:03 nixicon espanso[2693]: 16:40:03 [worker(2693)] [INFO] Querying modifier status...
Nov 20 16:40:03 nixicon espanso[2693]: 16:40:03 [worker(2693)] [ERROR] thread 'detect thread' panicked at 'called `Result::unwrap()` on an `Err` value: NoCompositor': espanso-detect/src/evdev/sync/wayland.rs:42
Nov 20 16:40:03 nixicon espanso[2693]: 16:40:03 [worker(2693)] [ERROR] thread 'engine thread' panicked at 'unable to receive from the init_rx channel: RecvError': espanso/src/cli/worker/engine/funnel/mod.rs:124
Nov 20 16:40:03 nixicon espanso[2693]: 16:40:03 [worker(2693)] [ERROR] Unable to block the LinuxEventLoop: receiving on an empty and disconnected channel
Nov 20 16:40:03 nixicon espanso[2693]: 16:40:03 [worker(2693)] [ERROR] thread 'main' panicked at 'unable to run main eventloop: receiving on an empty and disconnected channel': espanso/src/cli/worker/mod.rs:153
Nov 20 16:40:03 nixicon espanso[2679]: 16:40:03 [daemon(2679)] [ERROR] received unexpected exit code from worker 101, exiting
Nov 20 16:40:03 nixicon systemd[2028]: espanso.service: Main process exited, code=exited, status=101/n/a
Nov 20 16:40:03 nixicon systemd[2028]: espanso.service: Failed with result 'exit-code'.
Nov 20 16:40:03 nixicon systemd[2028]: espanso.service: Scheduled restart job, restart counter is at 3.
Nov 20 16:40:03 nixicon systemd[2028]: Started Espanso daemon.
Nov 20 16:40:03 nixicon espanso[2703]: 16:40:03 [daemon(2703)] [INFO] reading configs from: "/home/n8henrie/.config/espanso"
Nov 20 16:40:03 nixicon espanso[2703]: 16:40:03 [daemon(2703)] [INFO] reading packages from: "/home/n8henrie/.config/espanso/match/packages"
Nov 20 16:40:03 nixicon espanso[2703]: 16:40:03 [daemon(2703)] [INFO] using runtime dir: "/home/n8henrie/.cache/espanso"
Nov 20 16:40:03 nixicon espanso[2703]: 16:40:03 [daemon(2703)] [INFO] system info: NixOS v25.11 - kernel: 6.14.8-asahi
Nov 20 16:40:03 nixicon espanso[2703]: 16:40:03 [daemon(2703)] [INFO] kdotool missing or not available for the current wayland DE.
Nov 20 16:40:03 nixicon espanso[2703]: 16:40:03 [daemon(2703)] [WARN] keyboard layout watcher couldn't determine active layout.
Nov 20 16:40:03 nixicon espanso[2703]: 16:40:03 [daemon(2703)] [INFO] watching for changes in path: /home/n8henrie/.config/espanso
Nov 20 16:40:03 nixicon espanso[2703]: 16:40:03 [daemon(2703)] [INFO] espanso version: 2.3.0
Nov 20 16:40:03 nixicon espanso[2703]: 16:40:03 [daemon(2703)] [INFO] spawning the worker process...
Nov 20 16:40:03 nixicon espanso[2703]: 16:40:03 [daemon(2703)] [INFO] binded to IPC unix socket: /home/n8henrie/.cache/espanso/espansodaemonv2.sock
Nov 20 16:40:03 nixicon espanso[2710]: 16:40:03 [worker(2710)] [INFO] reading configs from: "/home/n8henrie/.config/espanso"
Nov 20 16:40:03 nixicon espanso[2710]: 16:40:03 [worker(2710)] [INFO] reading packages from: "/home/n8henrie/.config/espanso/match/packages"
Nov 20 16:40:03 nixicon espanso[2710]: 16:40:03 [worker(2710)] [INFO] using runtime dir: "/home/n8henrie/.cache/espanso"
Nov 20 16:40:03 nixicon espanso[2710]: 16:40:03 [worker(2710)] [INFO] system info: NixOS v25.11 - kernel: 6.14.8-asahi
Nov 20 16:40:03 nixicon espanso[2710]: 16:40:03 [worker(2710)] [INFO] kdotool missing or not available for the current wayland DE.
Nov 20 16:40:03 nixicon espanso[2710]: 16:40:03 [worker(2710)] [INFO] no appropriate WaylandAppInfoProvider found for current DE/WM
Nov 20 16:40:03 nixicon espanso[2710]: 16:40:03 [worker(2710)] [INFO] binded to IPC unix socket: /home/n8henrie/.cache/espanso/espansoworkerv2.sock
Nov 20 16:40:03 nixicon espanso[2710]: 16:40:03 [worker(2710)] [WARN] unable to determine keyboard layout automatically, please explicitly specify it in the configuration.
Nov 20 16:40:03 nixicon espanso[2710]: 16:40:03 [worker(2710)] [INFO] monitoring the status of the daemon process
Nov 20 16:40:03 nixicon espanso[2710]: 16:40:03 [worker(2710)] [INFO] using EVDEVSource
Nov 20 16:40:03 nixicon espanso[2710]: 16:40:03 [worker(2710)] [INFO] Querying modifier status...
Nov 20 16:40:03 nixicon espanso[2710]: 16:40:03 [worker(2710)] [ERROR] thread 'detect thread' panicked at 'called `Result::unwrap()` on an `Err` value: NoCompositor': espanso-detect/src/evdev/sync/wayland.rs:42
Nov 20 16:40:03 nixicon espanso[2710]: 16:40:03 [worker(2710)] [ERROR] thread 'engine thread' panicked at 'unable to receive from the init_rx channel: RecvError': espanso/src/cli/worker/engine/funnel/mod.rs:124
Nov 20 16:40:03 nixicon espanso[2710]: 16:40:03 [worker(2710)] [ERROR] Unable to block the LinuxEventLoop: receiving on an empty and disconnected channel
Nov 20 16:40:03 nixicon espanso[2710]: 16:40:03 [worker(2710)] [ERROR] thread 'main' panicked at 'unable to run main eventloop: receiving on an empty and disconnected channel': espanso/src/cli/worker/mod.rs:153
Nov 20 16:40:03 nixicon espanso[2703]: 16:40:03 [daemon(2703)] [ERROR] received unexpected exit code from worker 101, exiting
Nov 20 16:40:03 nixicon systemd[2028]: espanso.service: Main process exited, code=exited, status=101/n/a
Nov 20 16:40:03 nixicon systemd[2028]: espanso.service: Failed with result 'exit-code'.
Nov 20 16:40:04 nixicon systemd[2028]: espanso.service: Scheduled restart job, restart counter is at 4.
Nov 20 16:40:04 nixicon systemd[2028]: Started Espanso daemon.
Nov 20 16:40:04 nixicon espanso[2745]: 16:40:04 [daemon(2745)] [INFO] reading configs from: "/home/n8henrie/.config/espanso"
Nov 20 16:40:04 nixicon espanso[2745]: 16:40:04 [daemon(2745)] [INFO] reading packages from: "/home/n8henrie/.config/espanso/match/packages"
Nov 20 16:40:04 nixicon espanso[2745]: 16:40:04 [daemon(2745)] [INFO] using runtime dir: "/home/n8henrie/.cache/espanso"
Nov 20 16:40:04 nixicon espanso[2745]: 16:40:04 [daemon(2745)] [INFO] system info: NixOS v25.11 - kernel: 6.14.8-asahi
Nov 20 16:40:04 nixicon espanso[2745]: 16:40:04 [daemon(2745)] [INFO] kdotool missing or not available for the current wayland DE.
Nov 20 16:40:04 nixicon espanso[2745]: 16:40:04 [daemon(2745)] [WARN] keyboard layout watcher couldn't determine active layout.
Nov 20 16:40:04 nixicon espanso[2745]: 16:40:04 [daemon(2745)] [INFO] watching for changes in path: /home/n8henrie/.config/espanso
Nov 20 16:40:04 nixicon espanso[2745]: 16:40:04 [daemon(2745)] [INFO] espanso version: 2.3.0
Nov 20 16:40:04 nixicon espanso[2745]: 16:40:04 [daemon(2745)] [INFO] spawning the worker process...
Nov 20 16:40:04 nixicon espanso[2745]: 16:40:04 [daemon(2745)] [INFO] binded to IPC unix socket: /home/n8henrie/.cache/espanso/espansodaemonv2.sock
Nov 20 16:40:04 nixicon espanso[2753]: 16:40:04 [worker(2753)] [INFO] reading configs from: "/home/n8henrie/.config/espanso"
Nov 20 16:40:04 nixicon espanso[2753]: 16:40:04 [worker(2753)] [INFO] reading packages from: "/home/n8henrie/.config/espanso/match/packages"
Nov 20 16:40:04 nixicon espanso[2753]: 16:40:04 [worker(2753)] [INFO] using runtime dir: "/home/n8henrie/.cache/espanso"
Nov 20 16:40:04 nixicon espanso[2753]: 16:40:04 [worker(2753)] [INFO] system info: NixOS v25.11 - kernel: 6.14.8-asahi
Nov 20 16:40:04 nixicon espanso[2753]: 16:40:04 [worker(2753)] [INFO] kdotool missing or not available for the current wayland DE.
Nov 20 16:40:04 nixicon espanso[2753]: 16:40:04 [worker(2753)] [INFO] no appropriate WaylandAppInfoProvider found for current DE/WM
Nov 20 16:40:04 nixicon espanso[2753]: 16:40:04 [worker(2753)] [INFO] binded to IPC unix socket: /home/n8henrie/.cache/espanso/espansoworkerv2.sock
Nov 20 16:40:04 nixicon espanso[2753]: 16:40:04 [worker(2753)] [WARN] unable to determine keyboard layout automatically, please explicitly specify it in the configuration.
Nov 20 16:40:04 nixicon espanso[2753]: 16:40:04 [worker(2753)] [INFO] monitoring the status of the daemon process
Nov 20 16:40:04 nixicon espanso[2753]: 16:40:04 [worker(2753)] [INFO] using EVDEVSource
Nov 20 16:40:04 nixicon espanso[2753]: 16:40:04 [worker(2753)] [INFO] Querying modifier status...
Nov 20 16:40:04 nixicon espanso[2753]: 16:40:04 [worker(2753)] [ERROR] thread 'detect thread' panicked at 'called `Result::unwrap()` on an `Err` value: NoCompositor': espanso-detect/src/evdev/sync/wayland.rs:42
Nov 20 16:40:04 nixicon espanso[2753]: 16:40:04 [worker(2753)] [ERROR] thread 'engine thread' panicked at 'unable to receive from the init_rx channel: RecvError': espanso/src/cli/worker/engine/funnel/mod.rs:124
Nov 20 16:40:04 nixicon espanso[2753]: 16:40:04 [worker(2753)] [ERROR] Unable to block the LinuxEventLoop: receiving on an empty and disconnected channel
Nov 20 16:40:04 nixicon espanso[2753]: 16:40:04 [worker(2753)] [ERROR] thread 'main' panicked at 'unable to run main eventloop: receiving on an empty and disconnected channel': espanso/src/cli/worker/mod.rs:153
Nov 20 16:40:04 nixicon espanso[2745]: 16:40:04 [daemon(2745)] [ERROR] received unexpected exit code from worker 101, exiting
Nov 20 16:40:04 nixicon systemd[2028]: espanso.service: Main process exited, code=exited, status=101/n/a
Nov 20 16:40:04 nixicon systemd[2028]: espanso.service: Failed with result 'exit-code'.
Nov 20 16:40:04 nixicon systemd[2028]: espanso.service: Scheduled restart job, restart counter is at 5.
Nov 20 16:40:04 nixicon systemd[2028]: espanso.service: Start request repeated too quickly.
Nov 20 16:40:04 nixicon systemd[2028]: espanso.service: Failed with result 'exit-code'.
Nov 20 16:40:04 nixicon systemd[2028]: Failed to start Espanso daemon.
```

Restarting manually:

```
Nov 20 16:42:34 nixicon systemd[2028]: Started Espanso daemon.
Nov 20 16:42:34 nixicon espanso[4192]: 16:42:34 [daemon(4192)] [INFO] reading configs from: "/home/n8henrie/.config/espanso"
Nov 20 16:42:34 nixicon espanso[4192]: 16:42:34 [daemon(4192)] [INFO] reading packages from: "/home/n8henrie/.config/espanso/match/packages"
Nov 20 16:42:34 nixicon espanso[4192]: 16:42:34 [daemon(4192)] [INFO] using runtime dir: "/home/n8henrie/.cache/espanso"
Nov 20 16:42:34 nixicon espanso[4192]: 16:42:34 [daemon(4192)] [INFO] system info: NixOS v25.11 - kernel: 6.14.8-asahi
Nov 20 16:42:34 nixicon espanso[4192]: 16:42:34 [daemon(4192)] [INFO] kdotool missing or not available for the current wayland DE.
Nov 20 16:42:34 nixicon espanso[4192]: 16:42:34 [daemon(4192)] [WARN] keyboard layout watcher couldn't determine active layout.
Nov 20 16:42:34 nixicon espanso[4192]: 16:42:34 [daemon(4192)] [INFO] watching for changes in path: /home/n8henrie/.config/espanso
Nov 20 16:42:34 nixicon espanso[4192]: 16:42:34 [daemon(4192)] [INFO] espanso version: 2.3.0
Nov 20 16:42:34 nixicon espanso[4192]: 16:42:34 [daemon(4192)] [INFO] spawning the worker process...
Nov 20 16:42:34 nixicon espanso[4192]: 16:42:34 [daemon(4192)] [INFO] binded to IPC unix socket: /home/n8henrie/.cache/espanso/espansodaemonv2.sock
Nov 20 16:42:34 nixicon espanso[4204]: 16:42:34 [worker(4204)] [INFO] reading configs from: "/home/n8henrie/.config/espanso"
Nov 20 16:42:34 nixicon espanso[4204]: 16:42:34 [worker(4204)] [INFO] reading packages from: "/home/n8henrie/.config/espanso/match/packages"
Nov 20 16:42:34 nixicon espanso[4204]: 16:42:34 [worker(4204)] [INFO] using runtime dir: "/home/n8henrie/.cache/espanso"
Nov 20 16:42:34 nixicon espanso[4204]: 16:42:34 [worker(4204)] [INFO] system info: NixOS v25.11 - kernel: 6.14.8-asahi
Nov 20 16:42:34 nixicon espanso[4204]: 16:42:34 [worker(4204)] [INFO] kdotool missing or not available for the current wayland DE.
Nov 20 16:42:34 nixicon espanso[4204]: 16:42:34 [worker(4204)] [INFO] no appropriate WaylandAppInfoProvider found for current DE/WM
Nov 20 16:42:34 nixicon espanso[4204]: 16:42:34 [worker(4204)] [INFO] binded to IPC unix socket: /home/n8henrie/.cache/espanso/espansoworkerv2.sock
Nov 20 16:42:34 nixicon espanso[4204]: 16:42:34 [worker(4204)] [WARN] unable to determine keyboard layout automatically, please explicitly specify it in the configuration.
Nov 20 16:42:34 nixicon espanso[4204]: 16:42:34 [worker(4204)] [INFO] using EVDEVSource
Nov 20 16:42:34 nixicon espanso[4204]: 16:42:34 [worker(4204)] [INFO] monitoring the status of the daemon process
Nov 20 16:42:34 nixicon espanso[4204]: 16:42:34 [worker(4204)] [INFO] Querying modifier status...
Nov 20 16:42:34 nixicon espanso[4204]: 16:42:34 [worker(4204)] [WARN] unable to determine keyboard layout automatically, please explicitly specify it in the configuration.
Nov 20 16:42:34 nixicon espanso[4204]: 16:42:34 [worker(4204)] [INFO] using EVDEVInjector
Nov 20 16:42:34 nixicon espanso[4204]: 16:42:34 [worker(4204)] [INFO] using WaylandFallbackClipboard
```

### Additional context

Currently the service is wantedBy `default.target` which I think translates to `graphical.target` in this context, but espanso requires a **session**.

The below fixes this issue for X11 (xfce) and plasma wayland but not for Sway -- sway still requires the manual restart for some reason.

```
wantedBy = lib.mkForce [ "graphical-session.target" ];
```

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.14.8-asahi, NixOS, 25.11 (Xantusia), 25.11.20250819.2007595`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/pxnx7dbr0pz3qpgw2r315wdbb00afdw7-source`

### Notify maintainers

me
@numkem 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/463578
