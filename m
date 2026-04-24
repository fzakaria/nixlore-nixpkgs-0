From: "mivbobruiskgmailcom" <mivbobruiskgmailcom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problem: nomachine-client fails to install from stable NixOS repository
Date: Fri, 24 Apr 2026 22:44:07 +0000
Message-ID: <513209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513209
X-GitHub-Login: mivbobruiskgmailcom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to install nomachine-client from the stable NixOS channel (24.11), the build fails with a hash mismatch error.
Steps to reproduce
NIXPKGS_ALLOW_UNFREE=1 nix-shell -p nomachine-client
Full error output
these 2 derivations will be built:
  /nix/store/00r26mc8jjl0z4n00n3lrc7m1d0cypaz-nomachine_9.2.18_3_x86_64.tar.gz.drv
  /nix/store/g4pn2w8svx4z0kgv35q2604dmqmkyxhc-nomachine-client-9.2.18.drv
building '/nix/store/00r26mc8jjl0z4n00n3lrc7m1d0cypaz-nomachine_9.2.18_3_x86_64.tar.gz.drv'...

trying https://download.nomachine.com/download/9.2/Linux/nomachine_9.2.18_3_x86_64.tar.gz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
100    162 100    162   0      0    605      0                              0
100    154 100    154   0      0    276      0                              0
100 156.3k   0 156.3k   0      0  75443      0           00:02         99.93k
error: hash mismatch in fixed-output derivation '/nix/store/00r26mc8jjl0z4n00n3lrc7m1d0cypaz-nomachine_9.2.18_3_x86_64.tar.gz.drv':
         specified: sha256-/ElNG6zIOdE3Qwf/si9fKXMLxM81ZmRZmvbc6rw/M0c=
            got:    sha256-uPuuLBe62K2luS6I7tJqVIt40JeD8BDJOC4s//Ya6c8=
error: Cannot build '/nix/store/g4pn2w8svx4z0kgv35q2604dmqmkyxhc-nomachine-client-9.2.18.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xhfcbcjwhr7qjz32ava16g1kmnmdjf9i-nomachine-client-9.2.18

<h3>**Expected behavior**</h3>Package should download and build successfully.<h3>**Actual behavior**</h3>Build fails with hash mismatch error.<h3>**Environment**</h3>
- **OS:** NixOS
- **Channel:** stable (24.11 or earlier)
- **Command:** `NIXPKGS_ALLOW_UNFREE=1 nix-shell -p nomachine-client`<h3>**Root cause**</h3>NoMachine developers updated the contents of `nomachine_9.2.18_3_x86_64.tar.gz` on their servers while keeping the same filename. The hash in nixpkgs is now outdated.The archive has been updated at least twice, changing the hash:
Attempt | Hash
-- | --
Original (in nixpkgs) | sha256-/ElNG6zIOdE3Qwf/si9fKXMLxM81ZmRZmvbc6rw/M0c=
First update | sha256-iDF7Soh3GvSzpfc9+bTE1wLPr2n+SUR+jAyHJ8qqvX0=
Second update (current) | sha256-uPuuLBe62K2luS6I7tJqVIt40JeD8BDJOC4s//Ya6c8=

<h3>**Proposed fix**</h3>Update the hash in `pkgs/by-name/no/nomachine-client/package.nix`:diff<pre>src = fetchurl {
  url = "https://download.nomachine.com/download/9.2/Linux/nomachine_9.2.18_3_x86_64.tar.gz";
-  hash = "sha256-/ElNG6zIOdE3Qwf/si9fKXMLxM81ZmRZmvbc6rw/M0c=";
+  hash = "sha256-uPuuLBe62K2luS6I7tJqVIt40JeD8BDJOC4s//Ya6c8=";
};</pre><svg xmlns="http://www.w3.org/2000/svg" width="12" height="12" viewBox="0 0 12 12" fill="none" class="_9bc997d _33882ae"></svg><svg xmlns="http://www.w3.org/2000/svg" width="12" height="12" viewBox="0 0 12 12" fill="none" class="_9bc997d _28d7e84"></svg><h3>**Workaround for users**</h3>Add an overlay with the corrected hash:nix<pre># ~/.config/nixpkgs/overlays/nomachine-fix.nix
self: super: {
  nomachine-client = super.nomachine-client.overrideAttrs (oldAttrs: {
    src = super.fetchurl {
      url = "https://download.nomachine.com/download/9.2/Linux/nomachine_9.2.18_3_x86_64.tar.gz";
      hash = "sha256-uPuuLBe62K2luS6I7tJqVIt40JeD8BDJOC4s//Ya6c8=";
    };
  });
}</pre><svg xmlns="http://www.w3.org/2000/svg" width="12" height="12" viewBox="0 0 12 12" fill="none" class="_9bc997d _33882ae"></svg><svg xmlns="http://www.w3.org/2000/svg" width="12" height="12" viewBox="0 0 12 12" fill="none" class="_9bc997d _28d7e84"></svg>Or use `nixpkgs-unstable`:bash<pre>nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz -p nomachine-client --option allow-unfree true</pre><svg xmlns="http://www.w3.org/2000/svg" width="12" height="12" viewBox="0 0 12 12" fill="none" class="_9bc997d _33882ae"></svg><svg xmlns="http://www.w3.org/2000/svg" width="12" height="12" viewBox="0 0 12 12" fill="none" class="_9bc997d _28d7e84"></svg><h3>**Related issues**</h3>
- #329713 <https://github.com/NixOS/nixpkgs/issues/329713> — similar issue with version 9.4.14Expected behavior

Package should download and build successfully.
Actual behavior

Build fails with hash mismatch error.
Environment

    OS: NixOS

    Channel: stable (24.11 or earlier)

    Command: NIXPKGS_ALLOW_UNFREE=1 nix-shell -p nomachine-client

Root cause

NoMachine developers updated the contents of nomachine_9.2.18_3_x86_64.tar.gz on their servers while keeping the same filename. The hash in nixpkgs is now outdated.

The archive has been updated at least twice, changing the hash:
Attempt	Hash
Original (in nixpkgs)	sha256-/ElNG6zIOdE3Qwf/si9fKXMLxM81ZmRZmvbc6rw/M0c=
First update	sha256-iDF7Soh3GvSzpfc9+bTE1wLPr2n+SUR+jAyHJ8qqvX0=
Second update (current)	sha256-uPuuLBe62K2luS6I7tJqVIt40JeD8BDJOC4s//Ya6c8=
Proposed fix

Update the hash in pkgs/by-name/no/nomachine-client/package.nix:
diff

src = fetchurl {
  url = "https://download.nomachine.com/download/9.2/Linux/nomachine_9.2.18_3_x86_64.tar.gz";
-  hash = "sha256-/ElNG6zIOdE3Qwf/si9fKXMLxM81ZmRZmvbc6rw/M0c=";
+  hash = "sha256-uPuuLBe62K2luS6I7tJqVIt40JeD8BDJOC4s//Ya6c8=";
};

Workaround for users

Add an overlay with the corrected hash:
nix

# ~/.config/nixpkgs/overlays/nomachine-fix.nix
self: super: {
  nomachine-client = super.nomachine-client.overrideAttrs (oldAttrs: {
    src = super.fetchurl {
      url = "https://download.nomachine.com/download/9.2/Linux/nomachine_9.2.18_3_x86_64.tar.gz";
      hash = "sha256-uPuuLBe62K2luS6I7tJqVIt40JeD8BDJOC4s//Ya6c8=";
    };
  });
}

Or use nixpkgs-unstable:
bash

nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz -p nomachine-client --option allow-unfree true

Related issues

    [#329713](https://github.com/NixOS/nixpkgs/issues/329713) — similar issue with version 9.4.14

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513209
