From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CI: block PRs targeting master which have too many rebuilds
Date: Tue, 02 Sep 2025 16:50:33 +0000
Message-ID: <439634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439634
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What it says on the tin: let's block PRs that rebuild too much of the world. 

We can do this through the use of either failing CI action, or a blocking :x: review comment that explains matters. I prefer the second option.

# Rationale

It's a problem for Hydra when there are too many rebuilds. (TODO: link to authoritative source as to why this is.) So we attempt to [have about 500 rebuilds](https://github.com/NixOS/nixpkgs/blob/33fc2d127bd01a827296eea8986a4acfa79c9256/CONTRIBUTING.md#changes-causing-mass-rebuilds) as the limit for a single PR to `master` in order to have a regular cadence of builds pushed to cache.nixos.org by Hydra.

There are a few exceptions. The one I know about is the Linux kernel update process. (TODO: link authoritative source on that.)

For PRs with more rebuilds than that, we use [the staging branch](https://github.com/NixOS/nixpkgs/blob/33fc2d127bd01a827296eea8986a4acfa79c9256/CONTRIBUTING.md#staging). Changes to the staging branch are usually less comprehensively tested, since very few folks have access to an idle build farm with sufficient compute to build everything.

Changes are queued there until someone (usually @vcunat) makes a PR to merge things from `staging-next` into `master`. A special jobset on Hydra builds these, and the dedicated folks from the Staging channel monitor it and make targeted fixes directly against `staging-next`.

# See also

- https://github.com/NixOS/nixpkgs/issues/437208

---
GitHub: https://github.com/NixOS/nixpkgs/issues/439634
