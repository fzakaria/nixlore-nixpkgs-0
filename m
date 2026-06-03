From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: treewide: incorrect phase for versionCheckHook
Date: Wed, 03 Jun 2026 12:39:28 +0000
Message-ID: <527536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527536
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per [nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook), `versionCheckHook` should be specified in `nativeInstallCheckInputs` and not `nativeCheckInputs`

A quick search in nixpkgs, results in a lot of derivations:
```sh
rg "nativeCheckInputs = \[ versionCheckHook"

pkgs/by-name/gl/glasskube/package.nix
64:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/be/beeref/package.nix
41:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/sy/sylkserver/package.nix
49:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/sl/slipshow/package.nix
55:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/de/deja/package.nix
29:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/sq/sqruff/package.nix
44:  nativeCheckInputs = [ versionCheckHook ];

pkgs/development/python-modules/rns/default.nix
44:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/pd/pdftowrite/package.nix
80:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/ch/check50/package.nix
39:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/wa/warp-plus/package.nix
47:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/ze/zensical/package.nix
43:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/ty/typeinc/package.nix
30:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/gi/gi-docgen/package.nix
42:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/ye/yetris/package.nix
45:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/re/reef/package.nix
27:  nativeCheckInputs = [ versionCheckHook ];

pkgs/development/python-modules/ddgs/default.nix
51:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/re/render50/package.nix
38:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/co/compare50/package.nix
52:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/ne/netwatch/package.nix
30:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/up/updog/package.nix
38:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/tg/tgeraser/package.nix
31:  nativeCheckInputs = [ versionCheckHook ];

pkgs/development/python-modules/csaf-tool/default.nix
35:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/pi/piston-cli/package.nix
50:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/pi/pixel2svg/package.nix
25:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/zi/zint-qt/package.nix
57:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/ya/yaml2json/package.nix
29:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/st/style50/package.nix
53:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/cl/cli50/package.nix
33:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/ar/arsenal/package.nix
32:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/cl/clifm/package.nix
40:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/mi/migrate-to-uv/package.nix
36:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/sb/sbb-tui/package.nix
30:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/su/submit50/package.nix
34:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/go/golds/package.nix
29:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/go/gocatcli/package.nix
33:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/pr/project-graph/package.nix
80:  nativeCheckInputs = [ versionCheckHook ];

pkgs/by-name/go/gocovsh/package.nix
28:  nativeCheckInputs = [ versionCheckHook ];
```
(Do note that these example are not the full extent of the problem [because of outdated nixpkgs clone, rg not matching every case, etc.])

It's an issue I remarked because I've done it multiple times in my PRs and even reviewed PRs. I corrected them inside the PRs still open and, for the merged PR, there is PR #526416 (still open, btw) that should solve them. However, I did only the fixes for the PR I created or reviewed. There should be a bigger PR correcting the other instances of this problem. I might work on it one of these days if I have time, but, if someone wants to tackle the problem, thank you in advance.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/527536
