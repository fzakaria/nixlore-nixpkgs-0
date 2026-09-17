From: "claudiofreitas" <claudiofreitas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: gitea-actions-runner
Date: Thu, 17 Sep 2026 14:39:06 +0000
Message-ID: <564241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564241
X-GitHub-Login: claudiofreitas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

**Summary of issue below**: Provided documentation is login-walled source for `gitea-actions-runner` package, while `forgejo-runner` package has another documentation source which is open but not mentioned.

---

## Issue

I was looking for information on how to run a forgejo runner service on my machine.
The [NixOS official wiki](https://wiki.nixos.org/wiki/Forgejo#Actions_Runner) provides an example using the service `gitea-actions-runner` replacing the package with `pkgs.forgejo-runner`.

Investigating the documentation on search.nixos.org for the service, it mentions the instance settings should follow the https://gitea.com/gitea/runner/src/branch/main/internal/pkg/config/config.example.yaml. But this source is closed behind login and I do not wish to create a login on gitea.com just to verify documentation for running the its fork forgejo-runner.

I found forgejo-runner has its conterpart config.example.yaml source available at https://code.forgejo.org/forgejo/runner/src/branch/main/internal/pkg/config/config.example.yaml

I am not totally sure of the differences between each yaml configuration, but my guess is that whoever uses the gitea pkg would need to read the walled-source at https://gitea.com/gitea/runner/src/branch/main/internal/pkg/config/config.example.yaml, while whoever opts for the forgejo-runner fork would need to read the open-source https://code.forgejo.org/forgejo/runner/src/branch/main/internal/pkg/config/config.example.yaml

Would it make sense to update the documentation on `services.gitea-actions-runner.instances.<name>.settings` to also provide a link to the forgejo documentation, as well as instruction if they are interchangeable or one should follow the correspondent one depending on the choosen package?

Thank you!

## References

Target: `services.gitea-actions-runner.instances.<name>.settings`
- search.nixos.org link: https://search.nixos.org/options?channel=unstable&query=services.gitea-actions-runner.instances.%3Cname%3E.settings
- source link: https://github.com/NixOS/nixpkgs/blob/4c7870105e7f1fdf9c48688c8d7efc21abf0688a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix#L128

### Proposed solution
```markdown
Update documentation of `services.gitea-actions-runner.instances.<name>.settings` to include mention of the forgejo configuration file (https://code.forgejo.org/forgejo/runner/src/branch/main/internal/pkg/config/config.example.yaml), which has its source open.
```
### Notify maintainers

@superherointj
@techknowlogick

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
GitHub: https://github.com/NixOS/nixpkgs/issues/564241
