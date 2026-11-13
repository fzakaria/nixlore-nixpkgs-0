From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: set PYTHONPATH so subprocesses can find dependencies
Date: Fri, 13 Nov 2026 16:34:08 +0000
Message-ID: <575605.rc4565954497@nixpkgs.nixlore.dev>
In-Reply-To: <575605.patch.30787727de37@nixpkgs.nixlore.dev>
References: <575605@nixpkgs.nixlore.dev> <575605.patch.30787727de37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575605#discussion_r4565954497
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
> @@ -243,6 +245,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      "--set"
>      "FRONTEND_BUILD_DIR"
>      "${frontend}/share/open-webui"
> +    # Subprocesses spawned at runtime (e.g. RRULE parser) also need the Python path

Can't we patch the code to inherit PYTHONPATH?
