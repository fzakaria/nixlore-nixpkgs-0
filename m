From: "wvhulle" <wvhulle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/security.pam.services: fprintd fingerprint authentication fails after suspend/resume due to stale PAM sessions in screen locker
Date: Sat, 09 Aug 2025 14:32:39 +0000
Message-ID: <432276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432276
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I ran into an issue when I tried to fix the behaviour of the fingerprint sensor on my laptop, a Thinkpad X1 Gen 13. The model is quite new, so maybe some issues are expected.


The main problem was that, when I suspend the machine and resume it later on, the screenlock of KDE (but possibly also for other desktop environments) kicks in and shows a prompt for a password. However, I have configured `fprint` in my NixOS configuration to work with the screen locker. I cannot use my fingerprint (which I already enrolled and works with lock-screen without suspending).



I had the `fprint` service enabled and this as well:

```nix
  security.pam.services = {
    sddm.fprintAuth = false;
    sddm-autologin.fprintAuth = false;
    login.fprintAuth = false;
    sudo.fprintAuth = true;
    kscreenlocker.fprintAuth = true;
    polkit-1.fprintAuth = true;
  };
```

This was not sufficient however. After resuming, the screen lock would appear without asking me for my fingerprint. It only asked for my fingerprint when I had entered an empty or incorrect password and pressed enter. Then it would wait for my fingerprint.

It seemed to be a bug in `fprint` and I really had no idea on where to start to debugging it. I tried increasing the logging verbosity of all services involved.

In the end, after a lot of frustrating rebooting, suspending and resuming, Claude came up with this solution, which involves restarting the screenlock in case there are problems:

```nix
{
  systemd.services.fprintd-resume = {
    description = "Ensure fprintd works after resume without disrupting screen
  locker";
    after = [ "suspend.target" "sleep.target" ];
    wantedBy = [ "suspend.target" "sleep.target" ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = pkgs.writeShellScript "fprintd-resume" ''
        # Restart fprintd to reinitialize fingerprint device
        systemctl restart fprintd.service

        # Wait for fprintd to be ready
        for i in {1..10}; do
          if systemctl is-active fprintd.service >/dev/null 2>&1; then
            break
          fi
          sleep 1
        done

        # Test fprintd is working
        if ! fprintd-list 2>/dev/null | grep -q "found.*devices"; then
          echo "fprintd not ready after restart"
          exit 1
        fi

        # Restart screen locker to get fresh PAM session
        if pgrep -f kscreenlocker_greet >/dev/null; then
          echo "Restarting screen locker for fresh PAM connection"
          pkill -TERM kscreenlocker_greet || true
          sleep 1
          # KDE automatically starts new screen locker
          sleep 2
        fi

        echo "Fingerprint authentication restored after resume"
      '';
      TimeoutStartSec = "10";
    };
  };

  # Ensure proper PAM service exists
  security.pam.services.kde-fingerprint = {
    fprintAuth = true;
    unixAuth = true;  # Password fallback
  };
}
```

Afterwards, logs would show that the problem has been solved (I also tested it manually with fast or short suspend/resume sequences):

```txt
  Aug 09 15:10:24 x1 fprintd-resume[12345]: Fingerprint authentication restored
  after resume
  Aug 09 15:10:28 x1 kscreenlocker_greet[12389]: Successfully authenticated via
  fingerprint
```

Has anyone else had this problem? I feel like the solution to this problem could be much simpler. The situation is quite complicated for me and I don't immediately find information on the web to solve it in a clean way.

### Steps to reproduce

1. Enable fprintd on NixOS with KDE Plasma screen locking
2. Verify fingerprint authentication works on screen locker
3. Suspend the laptop (close lid, wait for sleep indicator LED to blink)
4. Resume the laptop (open lid)
5. Attempt fingerprint authentication on lock screen
6. Expected: Fingerprint sensor activates and accepts authentication
7. Actual: Fingerprint sensor appears inactive, only password works

### Expected behaviour

After resuming from sleep state, the screen locker should be listening for my fingerprint using `fprint`.

### Screenshots

_No response_

### Relevant log output

```console
The only thing I could see in the journal was this:

Journal entries:

  Aug 09 14:51:39 x1 kscreenlocker_greet[77258]: pam_unix(kde-fingerprint:auth):
   authentication failure; logname=wvhulle uid=1000 euid=1000 tty= ruser= rhost=
    user=wvhulle
  Aug 09 14:51:39 x1 kscreenlocker_greet[77258]: Failed to write to the pipe:
  Bad file descriptor.


# fprintd service working fine
$ fprintd-list wvhulle
Fingerprints for user wvhulle on Synaptics Sensors (press):
 - #0: right-index-finger

# But PAM configuration exists
$ cat /etc/pam.d/kde-fingerprint
auth sufficient pam_fprintd.so
auth sufficient pam_unix.so likeauth try_first_pass
auth required pam_deny.so

# Screen locker process exists but can't use fprintd
$ ps aux | grep kscreenlocker_greet
wvhulle    77258  0.1  0.4 kscreenlocker_greet --graceTime 5000
--immediateLock

Journal entries after fix:

  Aug 09 15:10:24 x1 fprintd-resume[12345]: Fingerprint authentication restored
  after resume
  Aug 09 15:10:28 x1 kscreenlocker_greet[12389]: Successfully authenticated via
  fingerprint
```

### Additional context

More information by Claude:

PAM sessions established at process startup cannot be refreshed at runtime.
  When fprintd restarts after resume to reinitialize the fingerprint device,
  preserved screen locker processes maintain stale PAM connections to the old
  fprintd instance.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.05 (Warbler), 25.05.807313.59e69648d345`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/ypg5dfrai9kw90jny6azphgypshy0fsj-nixos-25.05/nixos`

### Notify maintainers


@Majiir 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/432276
