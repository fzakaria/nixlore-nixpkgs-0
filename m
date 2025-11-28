From: "MatthiasvB" <MatthiasvB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The restic backup module should better scope the `forget` command
Date: Fri, 28 Nov 2025 16:17:42 +0000
Message-ID: <465973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465973
X-GitHub-Login: MatthiasvB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `restic` NixOS module has `pruneOpts` that allow specifying options for the forget+prune functionality of restic. However, currently they are a bit of a footgun.

When restic is run with the `forget` subcommand and any additional options like the `--keep*` subset, it forgets _all_ snapshots found in that repository (according to the policy), only providing _grouping_ to different hosts and paths. This leads to problems, one specific one I'll outline in the following:

For my use case, I have a sort of "long term" path and a "short term" path on my system. The assumption is that some - but not all - of the files in "short term" will eventually make it into "long term". Think pictures after deleting the bad ones. So, to conserve storage space, I back both paths up to the same repository. The assumption being that after the files changed location, the bits don't actually need to be updated in the repository. So I have different retention policies for snapshots from both locations: Keeping only the latest 3 from "short term" and basically indefinitely retaining a subset of the "long term" snapshots. However, since the mentioned scoping is missing in the NixOS module, I have, for months, effectively only kept 3 snapshots per path.

Therefore, I propose that by default, `--host <host>` and `(--path <path>)*` should be appended to the forget command, in order to avoid data loss for non-expert users.

You could argue that this is adding functionality on top of restic, which the restic project itself doesn't provide. But then, restic also has no way to tie `backup` and `forget` together the way the NixOS module does.

Given `paths` as the value the user sets as a module option, it should effectively look like this:
```nix
pruneOpts = pruneOpts ++ map (path: "--path ${path}") paths;
```
(I have not yet figured out how best to add the `<host>`, but I think that'd be fairly trivial)

@felipeqq2 @Tert0 @eyJhb @cheriimoya

---
GitHub: https://github.com/NixOS/nixpkgs/issues/465973
