From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sunshine: no mouse/keyboard input: Permission denied
Date: Sun, 26 Oct 2025 07:29:17 +0000
Message-ID: <455737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455737
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Sunshine since around a week (or less) ago, stopped recieving mouse and keyboard input from the client devices. Logs confirm that it gets no permission to create virtual mouse and keyboard.

### Steps to reproduce

1. Setup sunshine following the minimal setup from nixos wiki
```nix
  services.sunshine = {
    enable = true;
    autoStart = true;
    capSysAdmin = true;
    openFirewall = true; 
  };
```
2. Launch sunshine from command line (or reboot and it will autostart).
3. Use sunshine through moonlight either on pc or android.

### Expected behaviour

It should be recieving input from the client devices.

### Screenshots

_No response_

### Relevant log output

```console
Files too big, I will send them as 2 attachements. Main culprit is those lines:

Warning: Unable to create virtual mouse: Permission denied
Warning: Unable to create virtual keyboard: Permission denied
Warning: Gamepad xone is disabled due to Permission denied
Warning: Gamepad switch is disabled due to Permission denied
```

### Additional context

[sunshine-debug.log](https://github.com/user-attachments/files/23147302/sunshine-debug.log)
[sunshine-debug-sudo.log](https://github.com/user-attachments/files/23147301/sunshine-debug-sudo.log)

In the above log I launched sunshine successively through console and recorded the output with those two commands:
```console
$ sunshine &> sunshine-debug.log
$ sudo sunshine &> sunshine-debug-sudo.log
```
I had set sunshine to "Debug" log mode, in case there's anything useful.
With the first command, I get no input. With the second command (sudo) I get no audio.

Following sunshine's [instructions](https://docs.lizardbyte.dev/projects/sunshine/latest/md_docs_2troubleshooting.html#input-not-working), I added my user to the "input" group, but it didn't change anything:
```nix
  # Enable touchpad support (enabled default in most desktopManager).
  # services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.base = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "input" ]; # Enable ‘sudo’ for the user.
  #   packages = with pkgs; [
  #     tree
  #   ];
  };

  services.displayManager.autoLogin = {
    enable = true;
    user = "base";
  };
```

This indeed adds my user (named `base`) in the input group:
```console
$ groups base
base : users wheel networkmanager input
```

Also since my server where I run sunshine has no screen, I tried hosting sunshine on my laptop. Still didn't work.

The main culprit as you may see from the logs (related to the input) is this:
```log
Warning: Unable to create virtual mouse: Permission denied
Warning: Unable to create virtual keyboard: Permission denied
Warning: Gamepad xone is disabled due to Permission denied
Warning: Gamepad switch is disabled due to Permission denied
```

I notice from the journalctl logs that this issue started happening since 23rd of october (I had been using sunshine normally previously since around 2nd of October on my server):
```log
$ journalctl --user -u sunshine | grep "Unable to create virtual mouse: Permission denied"
Oct 23 11:15:44 nixos-base sunshine[2299]: [2025-10-23 11:15:44.627]: Warning: Unable to create virtual mouse: Permission denied
Oct 23 16:56:43 nixos-base sunshine[2286]: [2025-10-23 16:56:43.107]: Warning: Unable to create virtual mouse: Permission denied
Oct 24 19:05:43 nixos-base sunshine[2288]: [2025-10-24 19:05:43.572]: Warning: Unable to create virtual mouse: Permission denied
Oct 24 21:10:10 nixos-base sunshine[2302]: [2025-10-24 21:10:10.580]: Warning: Unable to create virtual mouse: Permission denied
Oct 24 21:17:52 nixos-base sunshine[2348]: [2025-10-24 21:17:52.538]: Warning: Unable to create virtual mouse: Permission denied
Oct 25 13:08:43 nixos-base sunshine[2351]: [2025-10-25 13:08:43.540]: Warning: Unable to create virtual mouse: Permission denied
Oct 25 16:52:46 nixos-base sunshine[14093]: [2025-10-25 16:52:46.141]: Warning: Unable to create virtual mouse: Permission denied
Oct 25 16:55:36 nixos-base sunshine[14093]: [2025-10-25 16:55:36.391]: Warning: Unable to create virtual mouse: Permission denied
Oct 25 16:58:15 nixos-base sunshine[2388]: [2025-10-25 16:58:15.570]: Warning: Unable to create virtual mouse: Permission denied
Oct 25 17:12:33 nixos-base sunshine[2351]: [2025-10-25 17:12:33.557]: Warning: Unable to create virtual mouse: Permission denied
```
Around that time Sunshine was updated in nixpkgs. Feels related, but others report normal operation of sunshine.

Furthermore, it may also be related to systemd, which released version 258 in October and previous release candidates for 258 had issues. My machines have systemd 258
```console
$ systemctl --version
systemd 258 (258)
```
I don't know if this is a nixpkgs or a sunshine issue..

Recent issue related to no input on sunshine repo: https://github.com/LizardByte/Sunshine/issues/4354
Systemd issue related to no input on old sunshine repo: https://github.com/loki-47-6F-64/sunshine/issues/52
Update request issue for sunshine on nixpkgs repo: https://github.com/NixOS/nixpkgs/issues/445607
Sunshine instructions for input: https://docs.lizardbyte.dev/projects/sunshine/latest/md_docs_2troubleshooting.html#input-not-working

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.54, NixOS, 25.11 (Xantusia), 25.11.20251022.01f116e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/sqilaxdxljyalv530z1qrd1q3nd4lyxq-source`

### Notify maintainers

@devusb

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
GitHub: https://github.com/NixOS/nixpkgs/issues/455737
