From: "Cal-Nine" <Cal-Nine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature Request: option to trigger nix-gc.service from nixos-upgrade.service
Date: Wed, 06 Aug 2025 05:55:12 +0000
Message-ID: <431363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431363
X-GitHub-Login: Cal-Nine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Module name
`auto-upgrade.nix`
Also relevant: `nix-gc.nix`

### Problem

I don't have a huge amount of storage so if I am using auto upgrade I also need auto garbage collection. I also have a slow system and have to build my own kernel, so both gc and builds can take a while and using a timer can make those two overlap and eat derivations as the auto-upgrade is building or copying them.

### Solution

Add an option to trigger the gc service on successful upgrade. I do this already, and it is the best way to have updates reliably complete overnight and leave me with a good amount of free storage. I used to achieve this with gc a few hours before the auto-upgrade trigger instead of a few hours after, but this is still less reliable (gc can sometimes last hours especially and still overlap with auto-upgrade) and can occasionally leave my storage nearly full all day since gc doesn't happen right after a build. 

#### Why only on success?
The types of big updates that are more likely to fail might fail can also take time, and it is good to keep any derivations built so far until the problem upgrade can be completed to speed up the build in the event of manual troubleshooting. The user can always run a manual gc if they need to quickly free up storage.
Potentially only gc on success could be an option too.

### Notify Maintainers
@raboof @liberodark @Stunkymonkey

---
GitHub: https://github.com/NixOS/nixpkgs/issues/431363
