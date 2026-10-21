From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/polkit: `pkexec` refuses authentication for AD/LDAP users logged in via SSH (but logged in via TTY works!)
Date: Wed, 21 Oct 2026 11:54:10 +0000
Message-ID: <557335.c6315264485@nixpkgs.nixlore.dev>
In-Reply-To: <557335@nixpkgs.nixlore.dev>
References: <557335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557335#issuecomment-6315264485
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now seen this also on some device with local accounts unrelated to AD. I suspect that there is an issue with the DBUS Broker. This is what I'm seeing in the `journalctl` during the erroneous behavior:

```console
polkit-agent-helper-1[2950379]: polkit-agent-helper-1: error response to PolicyKit daemon: GDBus.Error:org.freedesktop.PolicyKit1.Error.Failed: No session for cookie
```

Edit:

More context, from another machine:

```console
polkit-agent-helper-1[114059]: Pidfd not supported on this platform, disable polkit-agent-helper.socket and use setuid helper
polkit-agent-helper-1[114059]: polkit-agent-helper-1: pidfd not supported on this platform, disable polkit-agent-helper.socket and use setuid helper.
polkitd[3486160]: Operator of unix-process:43361:260113523 FAILED to authenticate to gain authorization for action org.freedesktop.policykit.exec for unix-process:43361:260113523 [-zsh] (owned by unix-user:wucke13)
pkexec[113310]: wucke13: Error executing command as another user: Not authorized [USER=root] [TTY=/dev/pts/1] [CWD=/home/wucke13] [COMMAND=/run/current-system/sw/bin/zsh]
systemd[1]: polkit-agent-helper@1-47910-113310-0.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: polkit-agent-helper@1-47910-113310-0.service: Failed with result 'exit-code'.
systemd[1]: Failed to start Authorization Manager Agent Helper (PID 113310/UID 0).
```
