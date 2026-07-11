From: "xfzv" <xfzv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox-unwrapped: wrong GTK theme/font used after updating from 74cc63f to 8f0500b
Date: Sat, 11 Jul 2026 20:20:30 +0000
Message-ID: <540847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540847
X-GitHub-Login: xfzv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Updating from 74cc63f702f7d60a557e152a57b40fb1fd0f72ac to 8f0500b9660505dc3cb647775fe9a978a74b5283, resulted in the following changes:
```console
% nix store diff-closures /nix/store/q9b5ss2lnf4mkxb5h0vx1sdx5s00dzv6-nixos-system-hostname-26.05.20260708.74cc63f /nix/store/kbxgsxvkn0j832k6m9ndxgklb7w1qvpd-nixos-system-hostname-26.05.20260710.8f0500b
firefox-unwrapped: -55.2 KiB
nixos-system-corsair: 26.05.20260708.74cc63f → 26.05.20260710.8f0500b
perl5.42.0-Compress-Raw-Bzip2: 2.206 → 2.218
perl5.42.0-Compress-Raw-Zlib: 2.206 → 2.222
perl5.42.0-IO-Compress: 2.206 → 2.220, 177.6 KiB
source: 38.9 KiB
```
Since then, Firefox doesn't respect GTK theme and font. Reverting to 74cc63f fixes the issue.

### Steps to reproduce

1. Run firefox from 74cc63f702f7d60a557e152a57b40fb1fd0f72ac: GTK theme and font are correct
2. Update to 8f0500b9660505dc3cb647775fe9a978a74b5283
3. Firefox no longer uses GTK theme and font

### Expected behaviour

Firefox still uses correct GTK theme and font.

### Screenshots

- Left: 74cc63f702f7d60a557e152a57b40fb1fd0f72ac (correct font and theme)
- Right: 8f0500b9660505dc3cb647775fe9a978a74b5283 (wrong font and theme):

https://github.com/user-attachments/assets/de4f61dc-681b-4019-ae6d-0185ab505dc0
https://github.com/user-attachments/assets/8e1507e4-2d25-4ae3-923f-e916a6d4adf3

https://github.com/user-attachments/assets/e7f37814-a195-4a2f-92c6-903ba0af08aa
https://github.com/user-attachments/assets/a0be989e-677c-4bab-9a59-d89642c259bd

https://github.com/user-attachments/assets/96af4ea2-1e60-4f18-beea-29cc300f1965
https://github.com/user-attachments/assets/1fb8bd38-958e-4eef-91f1-39fb894b64e5

### Relevant log output
```console

```
### Additional context

- Websites still use font defined in `font.name.sans-serif.x-western` and `font.name.serif.x-western` prefs. Only the Firefox UI is affected.

- Other GTK programs are not affected and still use my GTK theme/font.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.18.38, NixOS, 26.05 (Yarara), 26.05.20260708.8f0500b`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.7`
- nixpkgs: `/nix/store/dkxbk4sjs8p64vybnaby5mj3nl1rr31g-source`

### Notify maintainers

@booxter

@mweinelt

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
GitHub: https://github.com/NixOS/nixpkgs/issues/540847
