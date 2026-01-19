From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: switch from rec to finalAttrs in buildPythonPackage
Date: Mon, 19 Jan 2026 23:00:19 +0000
Message-ID: <481785.r3679820691@nixpkgs.nixlore.dev>
In-Reply-To: <481785@nixpkgs.nixlore.dev>
References: <481785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481785#pullrequestreview-3679820691
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This pull request refactors 48 Python package definitions to adopt the modern `finalAttrs` pattern instead of the legacy `rec` syntax, improving consistency and reducing the risk of attribute reference errors across the Python package ecosystem in nixpkgs.

**Changes:**
- Replaced `rec {` with `(finalAttrs: {` and updated closing braces from `}` to `})` across all affected packages
- Updated attribute references to use `finalAttrs.version`, `finalAttrs.pname`, `finalAttrs.src`, etc. instead of direct references
- Modified `inherit` statements to use `inherit (finalAttrs)` pattern where attributes are referenced within the package definition

### Reviewed changes

Copilot reviewed 47 out of 47 changed files in this pull request and generated 2 comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/by-name/yu/yubikey-manager/package.nix | Converted to finalAttrs pattern with proper src.tag and changelog references |
| pkgs/by-name/ya/yams/package.nix | Converted to finalAttrs pattern with rev reference |
| pkgs/by-name/xe/xed/package.nix | Converted mbuild dependency to finalAttrs pattern |
| pkgs/by-name/xb/xborders/package.nix | Converted to finalAttrs with proper inherit pattern in replaceVars |
| pkgs/by-name/wi/win2xcur/package.nix | Converted to finalAttrs with rev and changelog references |
| pkgs/by-name/un/unsilence/package.nix | Converted to finalAttrs pattern with rev reference |
| pkgs/by-name/um/umu-launcher-unwrapped/package.nix | Converted to finalAttrs with proper src, version, and changelog references |
| pkgs/by-name/th/thinkpad-scripts/package.nix | Converted to finalAttrs pattern with tag reference |
| pkgs/by-name/te/tesh/package.nix | Converted to finalAttrs but retains version from outer scope |
| pkgs/by-name/ta/tauon/package.nix | Converted both lynxpresence and tauon packages to finalAttrs |
| pkgs/by-name/st/stac-validator/package.nix | Converted to finalAttrs pattern with tag reference |
| pkgs/by-name/so/sosreport/package.nix | Converted to finalAttrs pattern with tag reference |
| pkgs/by-name/sc/scuba/package.nix | Converted to finalAttrs but inherits src/version from outer scope |
| pkgs/by-name/s-/s-tui/package.nix | Converted to finalAttrs pattern with tag reference |
| pkgs/by-name/ri/rivalcfg/package.nix | Converted to finalAttrs pattern with tag reference |
| pkgs/by-name/qn/qnotero/package.nix | Converted to finalAttrs pattern with tag reference |
| pkgs/by-name/py/pyrseas/package.nix | Converted both pgdbconn and pyrseas to finalAttrs pattern |
| pkgs/by-name/py/pydf/package.nix | Converted to finalAttrs with fetchPypi inherit pattern |
| pkgs/by-name/pr/present/package.nix | Converted to finalAttrs with fetchPypi inherit pattern |
| pkgs/by-name/pl/play-with-mpv/package.nix | Converted install-freedesktop dependency to finalAttrs |
| pkgs/by-name/ov/overturemaps/package.nix | Converted to finalAttrs with fetchPypi inherit pattern |
| pkgs/by-name/op/opsdroid/package.nix | Converted to finalAttrs with tag and changelog references |
| pkgs/by-name/op/openwebrx/package.nix | Converted js8py, owrx_connector, and openwebrx to finalAttrs |
| pkgs/by-name/op/open-fprintd/package.nix | Converted to finalAttrs pattern with rev reference |
| pkgs/by-name/nw/nwg-wrapper/package.nix | Converted to finalAttrs pattern with tag reference |
| pkgs/by-name/nw/nwg-clipman/package.nix | Converted to finalAttrs with tag and changelog references |
| pkgs/by-name/ni/nix-heuristic-gc/package.nix | Converted to finalAttrs pattern with tag reference |
| pkgs/by-name/ni/niriswitcher/package.nix | Converted to finalAttrs pattern with tag reference |
| pkgs/by-name/ne/nengo-gui/package.nix | Converted to finalAttrs pattern with tag reference |
| pkgs/by-name/my/mybbscan/package.nix | Converted to finalAttrs pattern with tag reference |
| pkgs/by-name/me/meerk40t-camera/package.nix | Converted to finalAttrs with fetchPypi inherit pattern |
| pkgs/by-name/li/lice/package.nix | Converted to finalAttrs with fetchPypi inherit pattern |
| pkgs/by-name/le/lesscpy/package.nix | Converted to finalAttrs with fetchPypi inherit pattern |
| pkgs/by-name/ip/iplookup-gtk/package.nix | Converted to finalAttrs with tag and changelog using src.tag |
| pkgs/by-name/in/infisicalsdk/package.nix | Converted to finalAttrs pattern with tag reference |
| pkgs/by-name/hy/hyp/package.nix | Converted to finalAttrs with fetchPypi inherit pattern |
| pkgs/by-name/ht/httpy-cli/package.nix | Converted to finalAttrs with fetchPypi version inherit |
| pkgs/by-name/gp/gp-saml-gui/package.nix | Converted to finalAttrs with src.rev in version calculation |
| pkgs/by-name/ga/garmin-grafana/package.nix | Converted to finalAttrs with tag and changelog references |
| pkgs/by-name/fw/fw-fanctrl/package.nix | Converted to finalAttrs pattern with tag reference |
| pkgs/by-name/fa/fastcov/package.nix | Converted to finalAttrs with tag and changelog references |
| pkgs/by-name/ea/easyeda2kicad/package.nix | Converted to finalAttrs with fetchPypi inherit pattern |
| pkgs/by-name/co/commitizen/package.nix | Converted to finalAttrs with tag and changelog using src.tag |
| pkgs/by-name/bo/boxflat/package.nix | Converted to finalAttrs with tag, version in setup.py, and changelog |
| pkgs/by-name/au/auto-cpufreq/package.nix | Converted to finalAttrs with tag and proper replaceVars inherit |
| pkgs/by-name/au/audiomatch/package.nix | Converted to finalAttrs with tag and changelog references |
| pkgs/by-name/ar/arouteserver/package.nix | Converted to finalAttrs with tag and changelog references |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
