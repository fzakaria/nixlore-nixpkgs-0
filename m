From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codex-acp: 0.9.2 -> 0.12.0
Date: Thu, 30 Apr 2026 08:45:54 +0000
Message-ID: <510691.rc3166696437@nixpkgs.nixlore.dev>
In-Reply-To: <510691.rc3157728209@nixpkgs.nixlore.dev>
References: <510691@nixpkgs.nixlore.dev> <510691.rc3157728209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510691#discussion_r3166696437
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex-acp/update.sh b/pkgs/by-name/co/codex-acp/update.sh
> @@ -0,0 +1,188 @@
> [...]
> +v8_match = re.search(r'\[\[package\]\]\nname = "v8"\nversion = "([^"]+)"', text)
> +if v8_match is None:
> +    raise SystemExit('Could not find v8 package version in Cargo.lock')
> +
> +print(codex_match.group(1))
> +print(codex_match.group(2))
> +print(v8_match.group(1))
> +PY

Reworked this to use standard shell tools with explicit match checks, and dropped `python3` from the updater environment.
