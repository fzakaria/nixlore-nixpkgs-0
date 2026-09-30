From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_dprint-plugins.dprint-plugin-markdown_0.20.0_?= =?utf-8?q?=E2=86=92_0.25.0?=
Date: Wed, 30 Sep 2026 18:07:14 +0000
Message-ID: <568748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568748
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Package name

dprint-plugins.dprint-plugin-markdown

### Upstream version

0.25.0

### Nixpkgs version

0.20.0

### Changelog

https://github.com/dprint/dprint-plugin-markdown/releases

### Additional context

0.25.0 adds the `table.minColumnWidth` option (dprint/dprint-plugin-markdown#284), which lets dprint write narrow table columns as prettier does

The other plugins in `dprint-plugins` are behind too, for example `dprint-plugin-json` 0.21.1 → 0.25.0 and `dprint-plugin-oxc` 0.2.0 → 0.42.0. The update bot does not fix this, for two reasons

**The update script fails in the bot's environment.** Since 2026-06-22, every r-ryantm run of `pkgs/by-name/dp/dprint/plugins/update-plugins.py` stops at `nixfmt: command not found` ([log](https://nixpkgs-update-logs.nix-community.org/dprint-plugins.dprint-plugin-biome/2026-09-24.log)). The run of 2026-06-13 still succeeded. The script writes each plugin file as Nix code and pipes it through `nixfmt`, and b68cc636d3 removed `nixfmt` from its shebang, because update scripts are meant to run in the Nixpkgs development shell. The bot does not run them there

A possible fix is to keep the plugin data (url, version, hash) in a JSON file that `default.nix` reads with `lib.importJSON`. The script then writes JSON with `json.dump` and needs no formatter, as other packages with a `sources.json` do

**The bot does not try `dprint-plugin-markdown` at all.** There are no nixpkgs-update logs for this attribute, although there are for `dprint-plugin-biome`, and 0.21.1 was released on 2026-02-06. I do not know why

Running the script in a shell with `nixfmt` updates every existing plugin, and all of them build on x86_64-linux

This report was researched and drafted with Claude Code (claude-opus-5-5). I reviewed the text

### Notify maintainers

@phanirithvij

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/568748
