From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yb: 0.1.0 -> 0.4.2, rewrite in Rust
Date: Wed, 01 Apr 2026 08:44:28 +0000
Message-ID: <504327.rc3020669736@nixpkgs.nixlore.dev>
In-Reply-To: <504327.patch.3ef9929bb2d5@nixpkgs.nixlore.dev>
References: <504327@nixpkgs.nixlore.dev> <504327.patch.3ef9929bb2d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504327#discussion_r3020669736
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yb/yb/package.nix b/pkgs/by-name/yb/yb/package.nix
> @@ -1,94 +1,206 @@
> [...]
> 
> +  buildInputs = [ pcsclite ];
> +
> +  postInstall = ''
> +    # Shell completions (generated at runtime via clap_complete).
> +    installShellCompletion --cmd yb \
> +      --bash <(YB_COMPLETE=bash $out/bin/yb | sed \
> +        -e '/^\s*) )$/a\    compopt -o filenames 2>/dev/null' \

The `sed` expressions use `\s` (e.g. `'^\s*) )$'`), but GNU/POSIX `sed` regex doesn’t support `\s` as “whitespace” (it’s treated as a literal `s`). This likely means the intended completion-script patch won’t apply. Use a POSIX character class like `[[:space:]]` (or enable ERE with `-E` and still use `[[:space:]]`) to match whitespace reliably.
```suggestion
        -e '/^[[:space:]]*) )$/a\    compopt -o filenames 2>/dev/null' \
```
