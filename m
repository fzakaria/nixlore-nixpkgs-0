From: "rhousand" <rhousand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] titus: init at 1.2.9
Date: Mon, 21 Sep 2026 16:48:11 +0000
Message-ID: <565565.r5269359499@nixpkgs.nixlore.dev>
In-Reply-To: <565565@nixpkgs.nixlore.dev>
References: <565565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565565#pullrequestreview-5269359499
X-GitHub-Login: rhousand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 565565`
Commit: `7b28e0766f1c969696d6113ecb699390148c0f75`

---
### `aarch64-darwin`

  ✅ 1 package built:

- titus

---

Built and ran on aarch64-darwin. `titus version` prints `Titus 1.2.9 (Go port of NoseyParker)`.

Checked a couple of things that looked like they might be redundant, and both turned out to be load-bearing — noting it so nobody else removes them:

- `gitMinimal` in `nativeBuildInputs` is required. Dropping it fails `pkg/enum` tests: `git_test.go:395: failed to init git repo: exec: "git": executable file not found in $PATH`.
- `__darwinAllowLocalNetworking = true` is required. Built sandboxed without it on aarch64-darwin, `cmd/titus` fails where tests call `httptest.NewServer` (`scan_scoring_scope_test.go:24`).

`buildGo127Module` also matches `go.mod` (`go 1.27.0`), and `asl20` matches upstream's Apache-2.0.

One small thing:

- `versionCheckProgramArg = [ "version" ];` would be better as a string, `versionCheckProgramArg = "version";`. The hook consumes it as a scalar (`pkgs/by-name/ve/versionCheckHook/hook.sh:71`, `cmdArg="$versionCheckProgramArg"`), and with `__structuredAttrs = true` a list becomes a bash array, so only element 0 is used. Works today because there's exactly one element, but a second arg would be silently dropped. In-tree usage is ~440 string to ~36 list.

Reviewed-by: rhousand <rhousand@users.noreply.github.com>
