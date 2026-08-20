From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS test driver documentation regressed on machine type specific args
Date: Thu, 20 Aug 2026 10:51:38 +0000
Message-ID: <554658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554658
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

I assume because of the introduction of the container support in the NixOS test driver, the manual now no longer lists machine type specific args such as `allow_reboot` of `machine.start()`.

The last NixOS 25.11 manual rendered the following:

https://github.com/user-attachments/assets/bcdb1cf5-a35a-4710-9c78-ebf982b323e2

while the current [26.05 manual](https://nixos.org/manual/nixos/stable/#ssec-all-machine-objects) renders:

https://github.com/user-attachments/assets/644cb946-9409-46fe-9520-3fa6087361d9

So in the current manual, one can no longer lookup how to make a NixOS test VM rebootable, because the only occurence of `allow_reboot` in the manual is:

https://github.com/user-attachments/assets/b56d919d-7de4-4235-b604-7aac2f86be76

### Proposed solution

I see two possibilities:

Either remove the all machine objects in favor of duplicated documentation, which is obviously not ideal because most methods are probably equal.

Or, if possible, repeat common methods in the specific sections when they describe an extended argument set. Maybe then also mark the method as overriding or so.

### Notify maintainers

I find no obvious maintainer list in `nixos/lib/test-driver`, so I notify the authors which introduced the support of nspawn containers hoping they also adapted the documentation generation: @kmein @jfly

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/554658
