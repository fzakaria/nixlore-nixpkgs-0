From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Merge queues make auditing difficult
Date: Mon, 27 Apr 2026 00:45:57 +0000
Message-ID: <513827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513827
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [list repository activities](https://docs.github.com/en/rest/repos/repos?apiVersion=2026-03-10#list-repository-activities) GitHub API endpoint is pretty good. We used it for the auditing code in [GHSA-67f2-674w-6g63](https://github.com/NixOS/nixpkgs/security/advisories/GHSA-67f2-674w-6g63). We also used to use it for the automation to automatically retire committers.

Unfortunately the merge queue makes it useless – the only [pull request merge activities](https://github.com/NixOS/nixpkgs/activity?activity_type=pr_merge) that show up now are when someone bypasses the queue. The [merge queue merge](https://github.com/NixOS/nixpkgs/activity?activity_type=merge_queue_merge) activity contains no user attribution at all and is generally very useless. We were lucky that the merge queue was enabled after the relevant risk period for the NixOS organization.

The [organization audit log](https://docs.github.com/en/organizations/keeping-your-organization-secure/managing-security-settings-for-your-organization/reviewing-the-audit-log-for-your-organization) does better here, but only org owners can access it, though https://github.com/NixOS/org/issues/249 may help there.

You can search for merge commits with a GitHub committer locally, but that can’t be done with the API, which is kind of annoying. It’s also hard to detect squash and rebase merges that way, IIRC. And you have to make sure to include all the development branches to catch everything.

It’s also not possible to search PRs for “merged by a given user”, which is something that has come up when manually checking for inactive users, and would have been nice for the audit.

Potential ideas for improvements:

* Require approving reviews for merge and dismiss approvals when the diff changes. This would at least make `reviewed-by:‹committer› is:merged` more useful, albeit imperfect. The downside is that it would add like four clicks to a basic PR merge.

* Do some kind of logging in CI. Ideally, this would be something included in the Git repository itself. For instance, we could potentially have CI attach [Git notes](https://git-scm.com/docs/git-notes) to either the merge or head commit of a PR in the merge queue, durably identifying the user that enqueued it in a way that can optionally be cloned and displayed in the Git log. (This would require [preventing people from bypassing the merge queue](https://github.com/NixOS/nixpkgs/issues/513826) to be fully effective.)

cc @NixOS/nixpkgs-ci

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513827
