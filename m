From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsyslog: 8.2606.0 -> 8.2608.0, fix CVE-2026-78002
Date: Wed, 02 Sep 2026 17:43:08 +0000
Message-ID: <558273.rc3916973193@nixpkgs.nixlore.dev>
In-Reply-To: <558273.rc3916583520@nixpkgs.nixlore.dev>
References: <558273@nixpkgs.nixlore.dev> <558273.rc3916583520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558273#discussion_r3916973193
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsyslog/package.nix b/pkgs/by-name/rs/rsyslog/package.nix
> @@ -66,29 +66,19 @@
> [...]
> -    # https://github.com/rsyslog/rsyslog/pull/7384
> -    (fetchpatch {
> -      name = "imjournal-invalidation-reopen-busy-loop.patch";
> -      url = "https://github.com/rsyslog/rsyslog/commit/383f80f21f16c3c94e7d7a57b0a5af12cdac9d75.patch";
> -      excludes = [ "ChangeLog" ];
> -      hash = "sha256-RlhXoK+dAPBN2wu4V7GoFw/d+uWQzO7+nUkW5+z7QJY=";
> +      name = "CVE-2026-78002.patch";
> +      url = "https://github.com/rsyslog/rsyslog/commit/667e3f61aec5ee02c5ee6f0f8accf6fe4301a9.patch";

Thanks. I can reproduce the 404 when opening the URL in a browser. A plain unauthenticated HTTP fetch of the exact same URL returns the complete patch:

```console
curl --config /dev/null -fsSL 'https://github.com/rsyslog/rsyslog/commit/667e3f61aec5ee02c5ee6f0f8accf6fe4301a9.patch'
```

A fresh `fetchpatch` run also succeeds with the declared `sha256-QsxOJCvr6VBbLbXzednwgvCfisSvNm6zfxPaMFxXVT0=` hash, and the commit is reachable from upstream `main`.
