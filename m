From: "SymphonySimper" <SymphonySimper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium: broken `chromium-browser.desktop`
Date: Sun, 18 Jan 2026 07:29:36 +0000
Message-ID: <481248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481248
X-GitHub-Login: SymphonySimper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The latest update has broken the desktop file. As in, it no longer shows up in Gnome applications search and overview. It is because of `@@EXTRA_DESKTOP_ENTRIES@@` at the end of the file. There is patch in upstream. I think that would fix the issue.

Patch: https://chromium.googlesource.com/chromium/src/+/fc7bbbb2f3ed5873d905f10c8fa379f5101de921%5E%21/#F0

- Diff of desktop file before and after [update](https://github.com/NixOS/nixpkgs/pull/480078)
```patch
--- chromium-browser.desktop	2026-01-18 12:37:39.112347431 +0530
+++ chromium-browser-latest.desktop	2026-01-18 12:57:19.364269909 +0530
@@ -112,7 +112,7 @@
 Icon=chromium
 Type=Application
 Categories=Network;WebBrowser;
-MimeType=application/pdf;application/rdf+xml;application/rss+xml;application/xhtml+xml;application/xhtml_xml;application/xml;image/gif;image/jpeg;image/png;image/webp;text/html;text/xml;x-scheme-handler/http;x-scheme-handler/https;x-scheme-handler/webcal;x-scheme-handler/mailto;x-scheme-handler/about;x-scheme-handler/unknown
+MimeType=application/pdf;application/rdf+xml;application/rss+xml;application/xhtml+xml;application/xhtml_xml;application/xml;image/gif;image/jpeg;image/png;image/webp;text/html;text/xml;x-scheme-handler/http;x-scheme-handler/https;@@URI_SCHEME@@x-scheme-handler/webcal;x-scheme-handler/mailto;x-scheme-handler/about;x-scheme-handler/unknown
 Actions=new-window;new-private-window;
 
 [Desktop Action new-window]
@@ -220,3 +220,4 @@
 Name[zh_CN]=新建隐身窗口
 Name[zh_TW]=新增無痕式視窗
 Exec=chromium --incognito
+@@EXTRA_DESKTOP_ENTRIES@@
```

### Steps to reproduce

Install `chromium` from latest unstable branch.

### Expected behaviour

`@@EXTRA_DESKTOP_ENTRIES@@` shouldn't be in the desktop file 

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.64, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/aqhcr0kv7d91rfm0ca77rbakjk5gkbq6-source`

### Notify maintainers

@networkException @emilylange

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
GitHub: https://github.com/NixOS/nixpkgs/issues/481248
