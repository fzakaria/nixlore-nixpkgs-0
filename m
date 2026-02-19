From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-cloud-sdk: fix readlink path resolution in shell hooks
Date: Thu, 19 Feb 2026 15:09:44 +0000
Message-ID: <492130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492130
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

After a fresh NixOS installation, including `google-cloud-sdk` in my configuration results in a persistent error message every time a new terminal session is opened. The SDK itself remains functional.

### Steps to reproduce

1. Add `google-cloud-sdk` to `home.packages` (Home Manager).
2. (Optional/Conflict) Add `google-cloud-sdk` to `environment.systemPackages`.
3. Rebuild and open a new terminal.

### Expected behaviour

The shell should initialize without any error messages related to the Cloud SDK components or environment hooks.

### Screenshots

_No response_

### Relevant log output
The error persists even after cleaning old generations with `nix-collect-garbage -d`.


```console
readlink: /nix/store/wx986cagyzbzwb6icbwzafyxkrifwj65-google-cloud-sdk-537.0.0/google-cloud-sdk/bin/.gcloud-wrapped: Invalid argument
readlink: /nix/store/wx986cagyzbzwb6icbwzafyxkrifwj65-google-cloud-sdk-537.0.0/google-cloud-sdk/bin: Invalid argument
```

### Additional context

I've tried to remove old profiles, reinstall it, and nothing works.

### System metadata

- System: NixOS 25.11
- Architecture: x86_64
- Kernel: tank0 6.18.10

### Notify maintainers

@iAmMrinal0 @marcusramberg @pradyuman @stephenmw @zimbatm @ryan4yin 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/492130
