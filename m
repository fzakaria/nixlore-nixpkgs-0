From: "vypxl" <vypxl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/security.pam: Update in gcp pam_oslogin_login rejects normal user logins
Date: Fri, 02 Jan 2026 08:22:25 +0000
Message-ID: <476160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476160
X-GitHub-Login: vypxl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

After updating my gcp vm to NixOS 25.11, it started rejecting my ssh login with the server log `fatal: Access denied for user nunu by PAM account configuration [preauth]`.
This happens because the google pam module started to reject instead of ignore non-gcp accounts.
The relevant line is https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/security/pam.nix#L769.

This was discussed in the [discourse](https://discourse.nixos.org/t/nixos-25-11-broke-ssh-into-gcp-instance/72687). There the suggested workaround is to simply disable the pam module.

I suggest that instead the default action should be `ignore` instead of `die`, to keep previous behavior. This should fall through on non-gcp login attempts and fail later if no other rule succeeds. Disclaimer: I am unsure if this is safe.

```diff
--- control = "[success=ok ignore=ignore default=die]";
+++ control = "[success=ok ignore=ignore default=ignore]";
```

Setting `security.pam.services.sshd.rules.account.oslogin_login.control = lib.mkForce "[success=ok ignore=ignore default=ignore]";` Resolves the issue for me.

### Steps to reproduce

Deploy a gcp vm with a config that includes the module `"${nixpkgs}/nixos/modules/virtualisation/google-compute-image.nix"`, and a normal user. Then, try to ssh into that user.

### Expected behaviour

The plain user login should succeed.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.29, NixOS, 26.05 (Yarara), 26.05.20251211.2fbfb1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/3x4zykgw2993df9a4l3dqcl7la79f4hf-source`

### Notify maintainers

@Majiir

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/476160
