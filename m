From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openvino-intel-npu-compiler: init at 2026.38-rc1
Date: Wed, 28 Oct 2026 17:54:55 +0000
Message-ID: <570230.rc4404179968@nixpkgs.nixlore.dev>
In-Reply-To: <570230@nixpkgs.nixlore.dev>
References: <570230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570230#discussion_r4404179968
X-GitHub-Login: SuperSandro2000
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

I would recommend to look if nix-update can do this better instead of string replacing
