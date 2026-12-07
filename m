From: "ttherealdev" <ttherealdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obsidian: crash at startup "Cannot read properties of undefined (reading 'origin')" on Electron 45
Date: Mon, 07 Dec 2026 05:04:59 +0000
Message-ID: <598604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598604
X-GitHub-Login: ttherealdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Obsidian 1.15.1 shows a "JavaScript error occurred in the main process" dialog at startup:
```
Uncaught Exception:
TypeError: Cannot read properties of undefined (reading 'origin')
    at Function.<anonymous> (/nix/store/…-obsidian-1.15.1/share/obsidian/obsidian.asar/main.js:76:1098)
```
The crash is in Obsidian's `session.defaultSession.webRequest.onBeforeRequest` handler for `app://` URLs in `obsidian.asar/main.js`:
```js
f.onBeforeRequest({urls:[yt+"*/*"]},(i,s)=>{let{frame:d,url:g}=i,C=d.origin, …
```
With nixpkgs' Electron (45.4.1), `details.frame` is undefined for some requests, so `d.origin` throws.

Workaround: patch that spot to `C=d?.origin` (repack `obsidian.asar` in `installPhase`); Obsidian then starts with no error. Older Electrons that might also work (39–44) are marked insecure.

### Steps to reproduce

1. Install `obsidian` (1.15.1) on nixos-unstable (reproduced on nixpkgs 58d0d3e).
2. Start it with a brand-new empty vault and no community plugins.
3. The "JavaScript error occurred in the main process" dialog appears.

### Expected behaviour

Obsidian starts without an error dialog.

### Additional context

Wayland (Hyprland), electron 45.4.1.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.65, NixOS, 26.11 (Zokor), 26.11.20261124.58d0d3e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/7341pi06qzdv05c4xizb50qv5f4pqhvg-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/598604
