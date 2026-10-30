From: "BHare1985" <BHare1985@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam-run / buildFHSEnv fails on Debian: bwrap: Can't find source path /etc/zoneinfo: No such file or directory
Date: Fri, 30 Oct 2026 19:38:34 +0000
Message-ID: <581102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581102
X-GitHub-Login: BHare1985
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this specific issue, not sure if its generic or just with with my semi-outdated debian.  The issue body was generated with Gemini Flash so may have errors. The only thing that changed since I last ran nix (~August) was that I updated the kernel because of the CVE that's out, but I had not messed with this project since august so it could be unrelated to the new kernel.


### Description
When running `steam-run` (or an FHS environment generated with `buildFHSEnv`) on a Debian host, launch fails immediately because Bubblewrap attempts to bind-mount `/etc/zoneinfo`.

On Debian (tested on Debian 10 Buster), timezone data lives under `/usr/share/zoneinfo` and `/etc/zoneinfo` does not exist.

### Error Output
```text
building '/nix/store/...-steam-run-1.0.0.87.drv'...
bwrap: Can't find source path /etc/zoneinfo: No such file or directory
```

### Steps to Reproduce
1. On a Debian host (e.g. Debian 10 Buster) where `/etc/zoneinfo` does not exist:
```bash
nix run nixpkgs#steam-run -- bash
```
2. Observe Bubblewrap failing to launch the container due to the missing source path.

### Root Cause
Bubblewrap is called with `--ro-bind /etc/zoneinfo /etc/zoneinfo` rather than `--ro-bind-try /etc/zoneinfo /etc/zoneinfo`. 

Because `/etc/zoneinfo` is not present on standard Debian installations (which keep tzdata in `/usr/share/zoneinfo`), `bwrap` immediately aborts with exit code 1.

### Expected Behavior
`buildFHSEnv` should use `--ro-bind-try /etc/zoneinfo /etc/zoneinfo` (or fall back to `/usr/share/zoneinfo`), allowing `steam-run` to run portably on non-NixOS distributions without requiring manual host filesystem modifications.

### Workaround
Creating a symlink on the host resolves the problem:
```bash
sudo ln -s /usr/share/zoneinfo /etc/zoneinfo
```

### System Metadata
```text
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.0-27-amd64, Debian GNU/Linux, 10 (buster), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/s1jp3p291v29gab8598262p4d3gkp5in-nixpkgs/nixpkgs`

OS: Debian GNU/Linux 10 (buster)
Kernel: 4.19.0-27-amd64
Nix CLI: nix (Nix) 2.35.1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/581102
