From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Docs: what to do with commonmark directives?
Date: Sun, 06 Sep 2026 10:44:42 +0000
Message-ID: <560490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560490
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

directives are specific to the Pandoc ecosystem and require preprocessing the source files to for support in the remark ecosystem.

This issue surfaced during docs.nixos.org migration. I ran into the same issue, when building https://noogle.dev.

There are a couple of specific styles that are not compatible with neither [remark-directive](https://github.com/remarkjs/remark-directive) (unified-js) nor with the more modern [Sätteri](https://github.com/bruits/satteri) parser. 

As the linked example shows directives are the outstanding deviation.
nixpkgs/nixos docs uses an "anonymous" directives house-syntax. Which is not supported in either of the two markdown parser implementations. This works in nixpkgs because we hand-roll our own parser.
But i would like to leverage the widely supported js-parsers, so we don't have to maintain the parser anymore.
Building parser-plugins like md-ast is preferred and much more lightweight.

Expected:

`:::example{#ex-fetchers-update-fod-hash}` 

what nixpkgs does:

`:::{.example #ex-fetchers-update-fod-hash}`

The problem is that the underlying markdown parsers for the javascript ecosystem do not support the Pandoc ecosystem syntax. They don't tokenize this format properly.
So we need to find a solution.

Considered:

- Investigate if we can extend the Sätteri parser somehow to properly tokenize our custom format. Seems not possible, since Sätteri only exposes the parsed ast to plugins.
- Treewide: migrate the syntax. I already have a script to do it automatically, that's easy. The risk here is the fallout in downstream option descriptions and downstream consumers of nixos-render-docs. Slow because nixos-render-docs must render both syntaxes over a deprecation window.
- Keep the input preprocessing forever.
- Upstream as contribution to the sätteri parser - Seems to contradict satteri remark-parity spec

---
GitHub: https://github.com/NixOS/nixpkgs/issues/560490
