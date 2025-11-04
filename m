From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openssh: 10.1p1 client ControlMaster interactive session regression?
Date: Tue, 04 Nov 2025 03:24:15 +0000
Message-ID: <458329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458329
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When OpenSSH 10.1p1 is serving as a `ControlMaster`, the presence of an additional interactive session made by other OpenSSH clients will wreak havoc on the connection, inducing very high latency for all interactive sessions.

### Steps to reproduce

Run
```
ssh -F none -o StrictHostKeyChecking=no -o ControlMaster=auto -o ControlPath=/run/user/$(id -u)/sshcm-%h-%p-%r localhost
```
twice.  If the 1st, CM, `ssh` is 10.1p1, then both interactive sessions will be unusably slow.  If, however, the 1st `ssh` is 9.9p2, as might be obtained by
```
nix-shell -p openssh -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/3e2cf88148e732abc1d259286123e06a9d8c964a.tar.gz
```
then everything is fine, even if the 2nd `ssh` is 10.1p1.  (If the 1st is 10.1p1 and the 2nd is 9.9p2, things are still broken, so I think it really is 10.1p1's CM behavior.)

Oddly, if I have _non-interactive_ sessions multiplexed over the CM socket -- multiple `ssh`-es using `-J` to bounce around or `sshfs` mounts established to a host that already had a CM in place -- everything's fine, regardless of whether the CM was created by an interactive login or not.

### Expected behaviour

Interactive session multiplexing should have worked in 10.1p1 as it did in 9.9p2.

### Screenshots

_No response_

### Relevant log output

I've tried running `ssh` with `-v` through `-vvv`, but nothing in the resulting chatter seems like it explains anything, just reflects some underlying pathology.  Here's what a 10.1p1 control master says before the 2nd connection gets a shell prompt back:

```console
debug1: multiplexing control connection
debug2: fd 8 setting O_NONBLOCK
debug3: fd 8 is O_NONBLOCK
debug1: channel 2: new mux-control [mux-control] (inactive timeout: 0)
debug3: channel_post_mux_listener: new mux channel 2 fd 8
debug3: mux_master_read_cb: channel 2: hello sent
debug3: mux_master_read_cb: channel 2 packet type 0x00000001 len 4
debug2: mux_master_process_hello: channel 2 client version 4
debug3: mux_master_read_cb: channel 2 packet type 0x10000004 len 4
debug2: mux_master_process_alive_check: channel 2: alive check
debug3: mux_master_read_cb: channel 2 packet type 0x10000002 len 57
debug2: mux_master_process_new_session: channel 2: request tty 1, X 0, agent 0, subsys 0, term "rxvt-unicode-256color", cmd "", env 0
debug3: mux_master_process_new_session: got fds stdin 9, stdout 10, stderr 11
debug1: channel 3: new session [client-session] (inactive timeout: 0)
debug2: mux_master_process_new_session: channel_new: 3 linked to control channel 2
debug2: channel 3: send open
debug3: send packet: type 90
debug3: receive packet: type 91
debug2: channel_input_open_confirmation: channel 3: callback start
debug2: client_session2_setup: id 3
debug2: channel 3: request pty-req confirm 1
debug3: send packet: type 98
debug2: channel 3: request shell confirm 1
debug3: send packet: type 98
debug3: client_repledge: enter
debug3: mux_session_confirm: sending success reply
debug2: channel_input_open_confirmation: channel 3: callback done
debug2: channel 3: open confirm rwindow 0 rmax 32768
```
the 9.9p2 CM will follow that up pretty quickly with
```console
debug3: receive packet: type 99
debug2: channel_input_status_confirm: type 99 id 3
debug2: PTY allocation request accepted on channel 3
debug2: channel 3: rcvd adjust 2097152
debug3: receive packet: type 99
debug2: channel_input_status_confirm: type 99 id 3
debug2: shell request accepted on channel 3
```
while the 10.1p1 CM doesn't get around to that for a while, but I think this is symptomatic, rather than causal.

### Additional context

I do not believe this is a duplicate of another report, but apologize if I've missed something.  I am aware of https://github.com/nixos/nixpkgs/issues/456221, but the reproducer here is not using `ControlPersist`.



### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.11 (Xantusia), 25.11pre888552.b3d51a0365f6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/nwf/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/nwf/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/nwf/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/nwf/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/jsm35mkk7kp6yd268rfwhp4f1bs0h397-lix-2.93.3/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


### Notify maintainers

@philiptaron @numinit @dasJ @Conni2461 @helsinki-Jo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/458329
