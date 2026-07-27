From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: 0.10.2 -> 0.11.0
Date: Mon, 27 Jul 2026 14:50:06 +0000
Message-ID: <546262.rc3658278898@nixpkgs.nixlore.dev>
In-Reply-To: <546262.patch.5c98447233cc@nixpkgs.nixlore.dev>
References: <546262@nixpkgs.nixlore.dev> <546262.patch.5c98447233cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546262#discussion_r3658278898
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
> @@ -149,20 +153,21 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
>        pymysql
>        pypandoc
>        pypdf
>        python-dotenv
> -      python-jose
>        python-mimeparse
>        python-multipart
>        python-pptx

Upstream v0.11.0 specifies `uvicorn[standard]`, but the package only depends on `uvicorn` and is missing the extra runtime dependencies that `standard` enables (e.g. `uvloop`, `httptools`, `watchfiles`, `websockets`, `pyyaml`). Adding them keeps the Nix closure aligned with upstream and avoids silently degraded server behavior.
