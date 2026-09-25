From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwen-code: 0.23.4 -> 0.25.0
Date: Fri, 25 Sep 2026 02:03:27 +0000
Message-ID: <566371.c5825470745@nixpkgs.nixlore.dev>
In-Reply-To: <566371@nixpkgs.nixlore.dev>
References: <566371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566371#issuecomment-5825470745
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we also add `nodejs` to `buildInputs`?

With `strictDeps = true`, `patchShebangs $out/share/qwen-code` leaves `cli-entry.js` as `#!/usr/bin/env node` because `nodejs` is only in `nativeBuildInputs`. This file is later exposed through `QWEN_CODE_CLI`, so it may be executed directly without the `/bin/qwen` wrapper.

For example, with `node` absent from `PATH`:

```console
[nix-shell:~/Projects/nixpkgs]$ env -i \
  PATH=/usr/bin:/bin \
  HOME="$HOME" \
  /nix/store/33z6iw26jljn7y9f4wx9zw2a13rw7yi8-qwen-code-0.24.4/share/qwen-code/cli-entry.js --version
env: 'node': No such file or directory
```

`buildNpmPackage` puts `nodejs` in both `nativeBuildInputs` and `buildInputs`.
