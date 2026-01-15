From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_dockerTools:_preserve_xattrs_from_buildImage_ro?= =?utf-8?q?ot-layer_and_layeredIm=E2=80=A6?=
Date: Thu, 15 Jan 2026 15:30:30 +0000
Message-ID: <463986.r3666202185@nixpkgs.nixlore.dev>
In-Reply-To: <463986@nixpkgs.nixlore.dev>
References: <463986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463986#pullrequestreview-3666202185
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The flag plumbing looks correct. It's properly passed through `buildImage -> mkRootLayer` and used in both `streamLayeredImage` code paths.

However, I don't see the xattr support check that I asked for.

Currently the flag just toggles `--xattrs --xattrs-include='*'` on the tar command, but tar won't fail if xattrs aren't present - it just includes them when available. This means a build could still silently succeed without xattrs if something in the pipeline tolerates the absence of xattrs support in the filesystem.

Suggestion: add an explicit check before tarring, e.g.:

(inside an `optionalString preserveXAttrsInRootLayer`)

```bash
# Verify xattrs support upfront. Without this check, a script that silently
# tolerates missing xattrs would cause a build impurity: the output depends
# on whether the filesystem supports xattrs.
(
  test_file=".nix-xattr-test-$RANDOM$RANDOM"
  touch "$test_file"
  if ! setfattr -n user.nixtest -v 1 "$test_file" 2>/dev/null; then
    echo "error: preserveXAttrsInRootLayer=true but xattrs not supported" >&2
    exit 1
  fi
  rm "$test_file"
)
```
