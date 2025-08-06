From: "Cal-Nine" <Cal-Nine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature Request: auto-rollback on auto-upgrade failure
Date: Wed, 06 Aug 2025 07:02:29 +0000
Message-ID: <431374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431374
X-GitHub-Login: Cal-Nine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Module name
`auto-upgrade.nix`

### Problem
It is not uncommon for one or more builds to fail on an upgrade if you have a lot of modules/packages installed, for example packages becoming marked as insecure, or build failures if you are on Unstable. This is a not ideal but ultimately a non-issue since upgrades can be so easily rolled back.
But for non critical applications, the auto-upgrade feature is excellent to keep the system up to date without needing to think about it. However:
If an upgrade fails, the user will encounter those same errors the next time they modify the configuration. It makes what should be a set and forget background task more of an inconvenience than running manual upgrades. Even in the types of situations where you can safely enable auto-upgrade, you still don't want to have to stop what you are doing to troubleshoot in the middle of another task.

### Solution
A roll back of the channel or flake in the event of failure. I'm not sure how to implement this, but for example I modified the nixos-upgrade.service script to back up my flake.lock file and then revert to it upon failure. It looks something like:
```
set +e
cp /etc/nixos/flake.lock /etc/nixos/flake.lock.bak &&
nix flake update --flake /etc/nixos &&
${config.system.build.nixos-rebuild}/bin/nixos-rebuild boot || (mv /etc/nixos/flake.lock.bak /etc/nixos/flake.lock && echo "Upgrade failed, rolled back"
rm /etc/nixos/flake.lock.bak
```
No idea how one would implement this for the nixpkgs module, but this is the missing piece for set and forget auto-upgrade. [I also run garbage collect on successful upgrade completion](https://github.com/NixOS/nixpkgs/issues/431363), so I know there is something wrong if my boot menu starts filling up with configurations and see what the problem is.

### More Context
See Issue https://github.com/NixOS/nixpkgs/issues/34902 – more useful links there too. The discussion is more about rolling back builds that complete but don't pass other requirements, and as [one comment suggested](https://github.com/NixOS/nixpkgs/issues/34902#issuecomment-438337876) this could potentially be implemented as a build flag if we knew what to actually check for. Seems to me like that might require more customised solutions per application.

Unsurprisingly this is well trodden territory, but I wanted to make an issue for this basic form of auto-rollback rather the broader topic of "safe auto-upgrades" in a more critical environment, because a) I suspect a basic rollback on failure is usually enough if you feel safe to do auto-upgrades at all, and b) and I am already doing this and finding it helpful.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/431374
