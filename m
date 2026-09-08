From: "LambdaP" <LambdaP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zotero: crashes while indexing stored HTML attachments
Date: Tue, 08 Sep 2026 14:46:19 +0000
Message-ID: <561292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561292
X-GitHub-Login: LambdaP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Zotero from Nixpkgs crashes during background full-text indexing of a stored HTML attachment.

The packaged application is Zotero 10.0.0 combined with Firefox ESR 140.15.0. The same minimized data/profile reproducer is indexed successfully by the official Zotero 10.0.1 Linux distribution, which uses Firefox ESR 140.14.0.

The relevant Zotero HTML-indexing implementation appears unchanged between these releases. This suggests a compatibility problem caused by Nixpkgs building Zotero with an independently updated Firefox ESR, but the comparison does not by itself prove whether the necessary fix is upgrading Zotero, pinning Gecko, or both.

### Steps to reproduce

1. Install and launch the Nixpkgs zotero package.
2. Use a Zotero data directory containing an unindexed stored HTML attachment.
3. Start Zotero and allow background full-text extraction to begin.
4. Zotero terminates with exit status 139.

I reduced the reproducer to:
- the Zotero database and full-text database;
- one stored HTML attachment;
- an empty, zero-byte .html file.

The file contents, remote resources, JavaScript, and original webpage are therefore not required to trigger the crash.

The crash requires:
- an attachment database record eligible for full-text extraction;
- the corresponding stored HTML file to exist;
- the full-text indexing subsystem to process it.

Removing the file or omitting fulltext.sqlite prevents the crash.

### Expected behaviour

Zotero should index the stored HTML attachment without terminating, as the official Zotero 10.0.1 Linux build does with the same isolated reproducer.

### Screenshots

_No response_

### Relevant log output
```console
IPDL protocol error: Illegal load attempt of blob: URL from web
Exiting due to channel error.
Segmentation fault (core dumped)

The core dump ends in the IPC/document-load error path:

nsProfileLock::FatalSignalHandler
mozilla::ipc::FatalError
mozilla::ipc::IProtocol::HandleFatalError
IPC::ParamTraits<mozilla::NotNull<RefPtr<nsDocShellLoadState>>>::Read
mozilla::net::PNeckoParent::OnMessageReceived
mozilla::dom::PContentParent::OnMessageReceived
```
### Additional context

zotero-10.0.0
Firefox ESR 140.15.0
x86_64-linux
NixOS 26.05
Nixpkgs revision c25784012c9982bca5b3e0de87e90bbdac8927d3

The installed derivation explicitly copies:

firefox-unwrapped-140.15.0esr

The official Zotero 10.0.1 Linux build reports Firefox ESR 140.14.0 and successfully indexed the identical minimized attachment, creating .zotero-ft-cache and the expected full-text database records.

I also tested replacing Zotero’s blob URL with a direct file URL in the Nix build. That prevented the crash and successfully indexed both the zero-byte reproducer and the original HTML snapshot. This demonstrates that the failure occurs in the blob-loading path, though using a file URL may not be the appropriate general fix because Zotero uses the blob to supply the attachment’s content type.

I can provide a privacy-stripped reproducer or additional core/debug details if useful.

### AI/automation disclosure

Disclosure: I used OpenAI Codex (GPT-5.6 Sol) to assist with debugging, minimization, source inspection, and drafting this report.
I manually reviewed the report and the supporting results before submission.

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.49, NixOS, 26.05 (Yarara), 26.05.20260906.c257840`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager-25.05.tar.gz, nixos-25.11"`
 - nixpkgs: `/nix/store/b4g939801j1k7k49qlj2z0m90cg6f4qh-source`
 ```
### Notify maintainers

@Mynacol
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
GitHub: https://github.com/NixOS/nixpkgs/issues/561292
