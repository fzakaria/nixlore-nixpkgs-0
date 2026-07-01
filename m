From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-sitter: make tree-sitter-grammars an overridable scope
Date: Wed, 01 Jul 2026 03:00:08 +0000
Message-ID: <537058.rc3502996169@nixpkgs.nixlore.dev>
In-Reply-To: <537058.rc3502078802@nixpkgs.nixlore.dev>
References: <537058@nixpkgs.nixlore.dev> <537058.rc3502078802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537058#discussion_r3502996169
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix

I think there are two reasonable priorities here.

Using `tree-sitter.grammars` for the built scope matches the Python/Typst package-set shape and makes the public extension point tidy. The cost is that `tree-sitter.grammars` currently exposes source specs, so external consumers using that passthru could break.

Keeping `tree-sitter.grammars` as source specs and putting the built scope at something like `tree-sitter.grammarPackages` is a little less elegant, but it preserves the existing public meaning while still letting `tree-sitter-grammars = recurseIntoAttrs tree-sitter.grammarPackages` and making overrides compose.

Given the chance of external consumers, I lean toward the backwards-compatible shape unless we think the `tree-sitter.grammars` source-spec passthru is safe to repurpose.
