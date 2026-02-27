From: "gui-wf" <gui-wf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/xdg/mime: auto-set defaults for URL scheme handlers
Date: Fri, 27 Feb 2026 15:48:49 +0000
Message-ID: <494847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494847
X-GitHub-Login: gui-wf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- After `update-desktop-database` generates `mimeinfo.cache`, parse it for `x-scheme-handler/*` entries that have exactly one registered handler and auto-set them as defaults in `$out/share/applications/mimeapps.list`
- These distribution-level defaults are overridden by `xdg.mime.defaultApplications` (`/etc/xdg/mimeapps.list`) and user-level config (`~/.config/mimeapps.list`), per the XDG MIME Applications spec lookup order

## Motivation

Some desktop environments (notably GNOME) require an explicit default in `mimeapps.list` to resolve URL scheme handlers. Having the handler declared only in `mimeinfo.cache` (via the `.desktop` file's `MimeType` field) is not sufficient. This causes browser-to-app authentication flows that rely on custom URL schemes (e.g. OAuth redirects via `slack://`, `discord://`) to fail silently - the browser opens the auth page, but clicking "Open App" does nothing.

Other Linux distributions get this for free because their package managers (dpkg, rpm, pacman) run post-install triggers that handle MIME database updates and default registration. On NixOS, `update-desktop-database` runs during system activation and generates `mimeinfo.cache`, but no defaults are set in `mimeapps.list` for URL scheme handlers unless the user explicitly configures `xdg.mime.defaultApplications`.

The fix only auto-sets defaults when there is a **single** registered handler for a scheme (e.g. only Slack handles `slack://`). Schemes with multiple handlers (e.g. `x-scheme-handler/http` with both Firefox and Chromium) are left for the user to configure.

Fixes: #301893

## Test plan

- [ ] Build a NixOS config with Slack (or another app declaring `x-scheme-handler/*` in its `.desktop` file) in `environment.systemPackages`
- [ ] After rebuild, verify `/run/current-system/sw/share/applications/mimeapps.list` exists and contains `x-scheme-handler/slack=slack.desktop` under `[Default Applications]`
- [ ] Verify `xdg-open slack://test` launches Slack
- [ ] Verify that `xdg.mime.defaultApplications` entries override the auto-generated defaults
- [ ] Verify that schemes with multiple handlers (e.g. `x-scheme-handler/http`) are NOT auto-set

---
GitHub: https://github.com/NixOS/nixpkgs/pull/494847
base-commit: 07e5422ad45b50fb2c1f13caf61a327d3a8103ef
