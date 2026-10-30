From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openvino-intel-npu-compiler: init at 2026.38-rc1
Date: Fri, 30 Oct 2026 12:12:37 +0000
Message-ID: <570230.rc4423469027@nixpkgs.nixlore.dev>
In-Reply-To: <570230.rc4404179968@nixpkgs.nixlore.dev>
References: <570230@nixpkgs.nixlore.dev> <570230.rc4404179968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570230#discussion_r4423469027
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvino-intel-npu-compiler/update.py b/pkgs/by-name/op/openvino-intel-npu-compiler/update.py
> @@ -0,0 +1,127 @@
> [...]
> +    )
> +    text = replace_field(text, "  src = fetchFromGitHub {", "tag", tag)
> +    text = replace_field(text, "  src = fetchFromGitHub {", "hash", src["hash"])
> +    text = replace_field(text, "  openvinoSrc = fetchFromGitHub {", "rev", openvino_rev)
> +    text = replace_field(
> +        text, "  openvinoSrc = fetchFromGitHub {", "hash", openvino["hash"]
> +    )
> +    package.write_text(text)

Switched to nix-update + `update-source-version`. 

nix-update can't do it alone: `--version-regex` joins capture groups with `.`, so it can't turn the tag into `2026.38-rc1`, and the openvino rev has to be read from `validation/openvino_config.json` in the new source. `update.sh` now computes the version and passes it via `--version`, then runs `update-source-version --source-key=openvinoSrc --rev=…` for the second source (same approach as `anytype`).
