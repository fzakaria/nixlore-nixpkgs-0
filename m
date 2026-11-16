From: "martinholters" <martinholters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: set PYTHONPATH so subprocesses can find dependencies
Date: Mon, 16 Nov 2026 08:31:54 +0000
Message-ID: <575605.rc4583486294@nixpkgs.nixlore.dev>
In-Reply-To: <575605.rc4565954497@nixpkgs.nixlore.dev>
References: <575605@nixpkgs.nixlore.dev> <575605.rc4565954497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575605#discussion_r4583486294
X-GitHub-Login: martinholters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
> @@ -243,6 +245,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      "--set"
>      "FRONTEND_BUILD_DIR"
>      "${frontend}/share/open-webui"
> +    # Subprocesses spawned at runtime (e.g. RRULE parser) also need the Python path

You mean patch open-webui to put whatever has been set with with `site.addsitedir` into the env var `PYTHONPATH` when spawning subprocesses? Or what do you mean with "inherit"? That seems more complicated and fragile. What would be the advantage? Or am I misunderstanding?
