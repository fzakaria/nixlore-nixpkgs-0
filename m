From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Security review team
Date: Thu, 26 Feb 2026 12:19:31 +0000
Message-ID: <494349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494349
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Me and @balsoft are creating the @NixOS/security-review team as an alternative to https://github.com/NixOS/org/issues/220. We invite others interested in keeping Nixpkgs secure to help out with the load, such that we can ensure the team's sustainability beyond just the funding we get for this with Tweag. We also appreciate any feedback!

Cc @NixOS/nixpkgs-core @NixOS/security

## Motivation

We want to ensure that "core" Nixpkgs packages get adequately reviewed for security to make it harder for an attacker to introduce vulnerabilities into Nixpkgs itself.

Core Nixpkgs packages are defined as packages whose compromise would have significant impact. Examples are the kernel, coreutils, systemd, and others. Generally these packages have many reverse dependencies and often run with elevated privileges.

The team is responsible for checking Nixpkgs itself for compromises, not the upstream source. This means checking that the right upstream source is used, that Nixpkgs-specific patches are well-understood and don't introduce vulnerabilities, compile configuration don't disable essential security measures, and similar considerations.

The threat to prevent is an attack against Nixpkgs in the form of compromised PRs being merged. Currently anybody can anonymously propose PRs to core packages, and even merge them if they add themselves as a maintainer, which are the only people notified of PRs, and many core packages don't even have any listed maintainers. Beyond maintainers merging PRs, all 200+ vetted committers merge PRs they come across, but with that number it's not unlikely that committer accounts can get compromised.

## Details

Name: Security Review
Handle: @NixOS/security-review
Description: Reviews changes to core packages for Nixpkgs security vulnerabilities (link to this issue)
Project board: https://github.com/orgs/NixOS/projects/111
Code Review settings (useful thanks to https://github.com/NixOS/nixpkgs/issues/447514):
- Enable auto assignment: Yes
  With default settings:
  - Only 1 person gets requested
  - [Round-robin scheme](https://docs.github.com/en/organizations/organizing-members-into-teams/managing-code-review-settings-for-your-team#routing-algorithms)

Current composition can be found [on the GitHub team page](https://github.com/orgs/NixOS/teams/security-review/members)

Responsibilities:
- Add the team as `meta.teams` to packages that the team deems core packages
- Review PRs for Nixpkgs-specific security issues when the team is requested for review
  - Once reviewed, mark as "Reviewed" in the project board. It's not required to leave a GitHub-style review

Member requirements:
- Be a [Nixpkgs committer](https://github.com/orgs/NixOS/teams/nixpkgs-committers)
- Be able to guarantee timely review times

Membership process:
- Joining: Ask to join in this issue
- Leaving: If requirements are not fulfilled anymore

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494349
