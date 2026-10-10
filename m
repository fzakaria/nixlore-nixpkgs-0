From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vllm-tt-plugin: init at 0.1.0-unstable-2026-10-09
Date: Sat, 10 Oct 2026 23:19:30 +0000
Message-ID: <569767.rc4239558293@nixpkgs.nixlore.dev>
In-Reply-To: <569767.rc4239104840@nixpkgs.nixlore.dev>
References: <569767@nixpkgs.nixlore.dev> <569767.rc4239104840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569767#discussion_r4239558293
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm-tt-plugin/default.nix b/pkgs/development/python-modules/vllm-tt-plugin/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +          # hence redirect to a file, then grep.
> +          ''
> +            (
> +            set -ex
> +            vllm --version >/tmp/vllm.log
> +            grep -qF -- '- tt -> vllm_tt_plugin.entrypoints:platform_plugin' /tmp/vllm.log
> +            touch $out
> +            )

no, I forgot to indent inside the subshell.
That subshell is to keep the effect of `set -x` local.
