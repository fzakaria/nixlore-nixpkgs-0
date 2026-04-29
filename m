From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yb: 0.1.0 -> 0.4.2, rewrite in Rust
Date: Wed, 29 Apr 2026 20:27:31 +0000
Message-ID: <514826.rc3163962140@nixpkgs.nixlore.dev>
In-Reply-To: <514826.patch.c4b0fa64b33a@nixpkgs.nixlore.dev>
References: <514826@nixpkgs.nixlore.dev> <514826.patch.c4b0fa64b33a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514826#discussion_r3163962140
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yb/yb/package.nix b/pkgs/by-name/yb/yb/package.nix
> @@ -1,97 +1,209 @@
> [...]
> +                            ! -name '*.d' ! -name '*.rmeta' \
> +                            -printf '%T@ %p\n' | sort -rn | head -1 | cut -d' ' -f2-)
> +                    if [ -z "$bin" ]; then
> +                      echo "ERROR: $name binary not found under target/" >&2
> +                      exit 1
> +                    fi
> +                    cp "$bin" $out/bin/$name
> +                  done

In the `yb-piv-harness-tests` helper derivation, `installPhase` searches `target/` using a relative path but never `cd`s into the directory where the build artifacts are produced. Right now this works only because `buildPhase` does `cd rust` and relies on the working directory carrying over to `installPhase`. Please make `installPhase` independent by explicitly `cd`ing to the build directory (or by searching `rust/target`), so future hook/phase changes don’t break the VM test packaging of `hardware_piv_tests` and `yb_cli_tests`.
