From: "chermnyx" <chermnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kdePackages: Plasma 6.5.5 -> 6.6
Date: Wed, 14 Jan 2026 12:58:43 +0000
Message-ID: <479797.c3749455625@nixpkgs.nixlore.dev>
In-Reply-To: <479797@nixpkgs.nixlore.dev>
References: <479797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479797#issuecomment-3749455625
X-GitHub-Login: chermnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it happen on every rebuild?

Yes

And it only happens when using plasma-login, it doesn't happen with sddm 


I have the following in the logs: (the name "Simple Desktop Display Manager" comes from upstream unit definition (`/nix/store/nll5g7nlbbydaz8z42vcx0x1pn677p2i-plasma-login-manager-6.5.90/lib/systemd/system/plasmalogin.service`)):

```
Jan 14 15:44:15 laptop plasmalogin-helper[2396]: Starting Wayland user session: "/nix/store/nll5g7nlbbydaz8z42vcx0x1pn677p2i-plasma-login-manager-6.5.90/share/plasmalogin/scripts/wayland-session" "/nix/store/x9fvb5740rbscnmpay5qw10q5dn2qywm-plasma-workspace-6.5.90/libexec/plasma-dbus-run-session-if-needed /nix/store/x9fvb5740rbscnmpay5qw10q5dn2qywm-plasma-workspace-6.5.90/bin/startplasma-wayland"
Jan 14 15:44:15 laptop plasmalogin[1968]: Session started true
Jan 14 15:44:20 laptop plasmalogin[1968]: Greeter stopping...
Jan 14 15:44:20 laptop plasmalogin[1968]: Auth: plasmalogin-helper exited with 255
Jan 14 15:44:20 laptop plasmalogin[1968]: Greeter stopped. PLASMALOGIN::Auth::HelperExitStatus(255)
Jan 14 15:59:27 laptop plasmalogin[1968]: Authentication error: PLASMALOGIN::Auth::ERROR_INTERNAL "Process crashed"
Jan 14 15:59:27 laptop plasmalogin[1968]: Auth: plasmalogin-helper (--socket /tmp/plasmalogin-auth-bfe88da2-3b64-45a2-9ee0-c9a72a16fb2a --id 1 --start /nix/store/x9fvb5740rbscnmpay5qw10q5dn2qywm-plasma-workspace-6.5.90/libexec/plasma-dbus-run-session-if-needed /nix/store/x9fvb5740rbscnmpay5qw10q5dn2qywm-plasma-workspace-6.5.90/bin/startplasma-wayland --user chermnyx) crashed (exit code 1)
Jan 14 15:59:27 laptop plasmalogin[1968]: Authentication error: PLASMALOGIN::Auth::ERROR_INTERNAL "Process crashed"
Jan 14 15:59:27 laptop plasmalogin[1968]: Auth: plasmalogin-helper exited with 1
Jan 14 15:59:27 laptop plasmalogin[1968]: Signal received: SIGTERM
Jan 14 15:59:27 laptop systemd[1]: Stopping Simple Desktop Display Manager...
Jan 14 15:59:27 laptop plasmalogin[1968]: Socket server stopping...
Jan 14 15:59:27 laptop plasmalogin[1968]: Socket server stopped.
Jan 14 15:59:27 laptop systemd[1]: plasmalogin.service: Deactivated successfully.
Jan 14 15:59:27 laptop systemd[1]: Stopped Simple Desktop Display Manager.
Jan 14 15:59:27 laptop systemd[1]: plasmalogin.service: Consumed 300ms CPU time, 92.7M memory peak, 77.1M read from disk, 716K written to disk.
```
