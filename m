From: "karantan" <karantan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Netdata: 1.44 (NixOS 24.05) -> 2.5.1 (NixOS 25.05) results in "File does not exist, or is not accessible:"
Date: Thu, 11 Sep 2025 08:02:14 +0000
Message-ID: <441990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441990
X-GitHub-Login: karantan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

After upgrading NixOS from 24.05 -> 25.05 I noticed that Netdata was also updated (as usual when NixOS gets updated) but after the upgrade when I tried to access it (via web) I saw "File does not exist, or is not accessible:".

From what I've gathered so far the problem is that netdata 2.5 doesn't ship with web dashboard by default. That said I'm not 100% certain this is the problem because in the [package](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/tools/system/netdata/default.nix#L220) I see that it should be enabled. Or at least it looks like it is.

Another clue I found that in the old version in the web directory I have a lot of files:
```bash
 $ ls /nix/store/nnq1sldqc3mi5kc6wkp293v5rk1b8bm3-netdata-1.44.3/share/netdata/web
asset-manifest.json               dashboard.slate.css        ilove.html            netdata-swagger.json                                   service-worker.js
console.html                      dash-example.html          images                netdata-swagger.yaml                                   sitemap.xml
css                               demo2.html                 index.html            old                                                    static
dashboard.css                     demo.html                  index-node-view.html  precache-manifest.e2d3811ef5e4b7e75e1f56d6ee92ef2c.js  switch.html
dashboard.html                    demosites2.html            infographic.html      refresh-badges.js                                      tv.html
dashboard_info_custom_example.js  demosites.html             lib                   registry-access.html                                   tv-react.html
dashboard_info.js                 favicon.ico                main.css              registry-alert-redirect.html                           v0
dashboard.js                      fonts                      main.js               registry-hello.html                                    v1
dashboard-react.js                goto-host-from-alarm.html  manifest.json         robots.txt                                             version.txt

```
and in the new version just 2:
```bash
 $ ls /nix/store/3rlq3z1w99d401ss81361h6f5nviia4i-netdata-2.5.1/share/netdata/web
netdata-swagger.json  netdata-swagger.yaml

```
### Steps to reproduce

Use the latest stable NixOS (25.05) and enable netdata service.

### Expected behaviour

Netdata web interface should work as before.

### Screenshots

https://github.com/user-attachments/assets/bff18255-8e82-43a7-b705-93c5423b1000

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
 $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/akgbjsg7qhnbwhfib8aj35il3i002d2r-5j5y90a6m6jssvg2xybf86xgkjfa4zab-source`
```
### Notify maintainers

@mkg20001, @rhoriguchi

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/441990
