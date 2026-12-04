From: "jorritvanderheide" <jorritvanderheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Backport to Stable: obsidian, pin electron to 43 (#595024)
Date: Fri, 04 Dec 2026 07:00:19 +0000
Message-ID: <597370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597370
X-GitHub-Login: jorritvanderheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Package name

obsidian

### Version in unstable

1.15.1 (on electron_43)

### Version in stable

1.15.1 (on electron_45 45.4.1)

### Reasoning for backport

Backport #595024 to release-26.11. On 26.11, every Obsidian launch throws this error, and files don't get indexed:
```
Uncaught Exception TypeError: Cannot read properties of undefined (reading 'origin')
    at Function.<anonymous> (.../obsidian-1.15.1.asar/main.js:76:1098)
```
This is #594743. #595024 fixed it on master by pinning Electron 43, but it merged on 2026-11-29 without a backport label, so 26.11 shipped with Obsidian on Electron 45.4.1.

To check: on 26.11, `obsidian.override { electron = electron_45; }` (the current default) throws on every launch, and `obsidian.override { electron = electron_43; }` starts cleanly. The change is a one-line bug fix with no version bump, so it fits the release guidelines.

### Notify maintainers

@ConradMearns @zaninime @kashw2 @w-lfchen @Prince213

---
**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this backport does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+in%3Atitle+backport).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+port+to+stable%22+).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/597370
