From: "wvhulle" <wvhulle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/security.pam.services: fprintd fingerprint authentication fails after suspend/resume due to stale PAM sessions in screen locker
Date: Wed, 26 Nov 2025 12:31:24 +0000
Message-ID: <432276.c3581110325@nixpkgs.nixlore.dev>
In-Reply-To: <432276@nixpkgs.nixlore.dev>
References: <432276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432276#issuecomment-3581110325
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a solution. The pam_fprintd module caches its D-Bus connection to fprintd. When fprintd restarts (due to USB re-enumeration or manual restart), the cached connection becomes invalid. The module detects the D-Bus name owner change but cannot gracefully reconnect within the same PAM session.

This is a design limitation: PAM sessions are serialized and cannot be refreshed without restarting the process that initiated them (in this case, `kscreenlocker_greet`).

# Workaround

After resume, fprintd starts fresh via D-Bus activation when kscreenlocker_greet needs it. Since fprintd wasn't running during suspend, pam_fprintd establishes a new connection rather than trying to use a stale one.

Shutdown the `fprintd` service before suspend.

```nix
{
 powerManagement.powerDownCommands = ''
    ${pkgs.systemd}/bin/systemctl stop fprintd.service 2>/dev/null || true
  '';
}
```

# Suggested fix

The pam_fprintd module should handle D-Bus service restarts gracefully by:

1. Detecting the "name owner changed" condition
2. Releasing any stale device claims
3. Re-establishing a fresh connection to the new fprintd instance
4. Retrying the authentication operation

Alternatively, fprintd could implement suspend/resume awareness to cleanly release USB devices before suspend and reclaim them after resume, maintaining D-Bus connection stability.
