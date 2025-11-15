From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonschema-cli: 0.33.0 -> 0.37.1
Date: Sat, 15 Nov 2025 13:13:47 +0000
Message-ID: <461845.r3468063827@nixpkgs.nixlore.dev>
In-Reply-To: <461845@nixpkgs.nixlore.dev>
References: <461845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461845#pullrequestreview-3468063827
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The changelog shows that some breaking changes were introduced, at least in the library.
As for the CLI crate, it appears that the only change is the report format. I don't consider this a notable breaking change.
However, to be cautious, I will wait to use the merge-bot until the merge restriction for the 25.11 release is unlocked.
Since I am unable to set this PR to the draft state, I will only add the `2.status: wait for branch‐off` label.
```bash
schema_path="$(mktemp -u)"

cat<<EOF >"$schema_path"
{
  "type": "object",
    "properties": {
      "foo": { "type": "string" }
    },
  "unevaluatedProperties": false
}
EOF

instance_path="$(mktemp -u)"

cat<<EOF >"$instance_path"
{
  "foo": 123,
  "bar": "unexpected"
}
EOF
```
```console
> nix run nixpkgs/c5ae371f1a6a7fd27823bc500d9390b38c05fa55#jsonschema-cli -- --version
Version: 0.33.0

> nix run nixpkgs/c5ae371f1a6a7fd27823bc500d9390b38c05fa55#jsonschema-cli -- --instance "$instance_path" "$schema_path"
/tmp/tmp.MbiAn9Z9J8 - INVALID. Errors:
1. 123 is not of type "string"
2. Unevaluated properties are not allowed ('bar', 'foo' were unexpected)

> /nix/store/l0c5p8agmpkz6jg54mfna6n47iydrvq5-jsonschema-cli-0.34.0/bin/jsonschema-cli --instance "$instance_path" "$schema_path"
/tmp/tmp.MbiAn9Z9J8 - INVALID. Errors:
1. 123 is not of type "string"
2. Unevaluated properties are not allowed ('bar' was unexpected)
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 461845`
Commit: `a2e0970b4d87fa0dc26f6acffb77a20bcd12a2d1`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jsonschema-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jsonschema-cli

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- jsonschema-cli

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- jsonschema-cli

Reviewed-by: kachick <kachick@users.noreply.github.com>
