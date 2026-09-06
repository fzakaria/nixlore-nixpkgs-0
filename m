From: "Midar" <Midar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sickgear: Contains multiple ways for a MITM to perform remote code execution
Date: Sun, 06 Sep 2026 21:45:45 +0000
Message-ID: <560697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560697
X-GitHub-Login: Midar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

sickgear has multiple ways for executing remote code provided by a MITM.

In summary:
* It disables certificate verification for TLS
* In many different situations, it downloads files that it then executes:
  * During startup if it thinks the DB was downgraded, it downloads a .py file and executes it
  * Auto-updater downloads and extracts new version - again with certs disabled and reverting any patches that were made by the distribution (it seems NixOS had none?). Though that only works when the files are owned by the user.
  * During startup, it checks if dependencies should be updated and then uses pip to install them, including a custom index
  * Every 10 minutes, it downloads and extracts a file called alt.rar (the reason is unclear). This also shipped with a rarfile version that had an arbitrary file write via symlink: https://github.com/markokr/rarfile/issues/114 This has been updated in the latest version, though, but might be relevant for people who ran an older version of it on their system for a while
  * (There is some other questionable stuff going on (downloads obfuscated files regularly, unclear what it does with them). I have not found a way to exploit those, so I am not going to claim anything, just making other people aware in case they want to look deeper)

I reported those upstream in https://github.com/SickGear/SickGear/issues/1517, but was met with hostility instead, my comments being edited to misrepresent what I said and me being slandered.

The package was removed from pkgsrc as a result. What you do with it is up to you, of course, but I wanted to bring it to your attention, as at least for pkgsrc, I came to the conclusion that it is unsuitable for packaging.

Users who had this running while connected to an unencrypted Wi-Fi might also consider whether they want to rotate all their credentials and reimage their machine (I will), as any MITM could easily execute arbitrary code.

### Steps to reproduce

Just run it.

### Expected behaviour

No remote code execution. Neither for MITM nor for the software author.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

Not running nix. Just a courtesy heads up from one maintainer to another.

### Notify maintainers

@rembo10 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/560697
