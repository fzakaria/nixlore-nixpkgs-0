From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agent-browser: init at 0.23.3
Date: Mon, 30 Mar 2026 20:38:12 +0000
Message-ID: <498228.rc3012085113@nixpkgs.nixlore.dev>
In-Reply-To: <498228.patch.7e5373f9a7e0@nixpkgs.nixlore.dev>
References: <498228@nixpkgs.nixlore.dev> <498228.patch.7e5373f9a7e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498228#discussion_r3012085113
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/agent-browser/package.nix b/pkgs/by-name/ag/agent-browser/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
> +
> +  __darwinAllowLocalNetworking = true;
> +
> +  # skills/ contains SKILL.md for tools like Claude Code
> +  postInstall = ''
> +    mkdir -p $out/lib/agent-browser

Nitpick, maybe in `$out/share`? These are more like data files, not libraries.
