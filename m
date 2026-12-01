From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: awscli (AWS CLI v1): remove before 27.05 branch-off
Date: Tue, 01 Dec 2026 06:35:47 +0000
Message-ID: <595967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595967
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AWS CLI v1 reaches end of support on **2027-07-15**, which falls during the lifetime of the 27.05 release: https://aws.amazon.com/blogs/developer/cli-v1-maintenance-mode-announcement

We already started the deprecation process in #583585, backported it to 26.11 in #595951, and mentioned it in the 26.11 release notes.

As a result, users on 26.11 and unstable now get a warning when using `awscli`. The remaining step is to actually remove it, and this issue is here to make sure we don't forget to do so **before the 27.05 branch-off**.

### To do

- [x] Mark `awscli` as deprecated on master and backported to 26.11 release

- [ ] Remove `awscli` and add a `throw` in `pkgs/top-level/aliases.nix` pointing users to `awscli2`.

  I don't think we should alias it to `awscli2` just yet. There are some behavioral differences between the two versions, so we'd rather give users a clear error than silently switch them to AWS CLI v2 that behave differently.

- [ ] Deal with `pacu`, which still depends on AWS CLI v1.

  If upstream has migrated to v2 by then ([RhinoSecurityLabs/pacu#446](https://github.com/RhinoSecurityLabs/pacu/issues/446)), we can update it accordingly. Otherwise, we'll have to remove it as well and add a `throw` of its own.

- [ ] Remove the optional `awscli` dependency from `python3Packages.aiobotocore` (also inherited by `python3Packages.s3fs`) and from `skypilot`.

- [ ] Update the 27.05 release notes to mention the removal:

  > `awscli` (AWS CLI v1) has been removed. Use `awscli2` instead.

- [ ] In 27.11, turn `awscli` into a regular alias for `awscli2`, once users have had a full release cycle to migrate to AWS CLI v2.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/595967
