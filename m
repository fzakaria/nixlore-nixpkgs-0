From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virglrenderer: venus/vulkan is broken
Date: Mon, 01 Jun 2026 17:48:46 +0000
Message-ID: <526801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526801
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

1. Using virglrenderer with venus doesn't work. It complains about not being able to find/load some vulkan so. (verified NOT working, with `vkcube` in a VM).
2. I skimmed the changelog on nixpkgs and upstream.
3. Seems the person that added venus support is no longer around (might explain why it's regressed, probably for a couple version bumps at least).
4. Anyway, upstream has a `vulkan-dload` option. I hacked in a mesonOption to turn that off, and then `virglrenderer` started working. (Verified with `vkcube` in a VM)

### Steps to reproduce

run a VM with venus support, try to run a vulkan app inside. It won't work, and you'll get errors in your qemu terminal output

### Expected behaviour

It works

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Probably should disable dynamic vulkan loading? Or maybe fix it? I can't remember if Vulkan is meant to be dynamically loaded like OpenGL drivers, or if disabling dload is right for vulkan??

### System metadata

(I can't run this from the target machine, at least not right now. But I'm fairly confident about this bug and its fix...)

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/526801
