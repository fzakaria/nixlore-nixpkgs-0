From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.certifi: use system certificate bundle
Date: Mon, 07 Dec 2026 16:33:55 +0000
Message-ID: <589174.rc4828537148@nixpkgs.nixlore.dev>
In-Reply-To: <589174.rc4800814303@nixpkgs.nixlore.dev>
References: <589174@nixpkgs.nixlore.dev> <589174.rc4800814303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589174#discussion_r4828537148
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/certifi/core.py b/pkgs/development/python-modules/certifi/core.py
> @@ -0,0 +1,35 @@
> [...]
> +    "/etc/ssl/certs/ca-certificates.crt",
> +    "/etc/ssl/ca-bundle.pem",
> +    "/etc/ssl/certs/ca-bundle.crt",
> +    "/etc/pki/tls/certs/ca-bundle.crt",
> +    "/etc/ssl/cert.pem",
> +)
> +
> +@functools.cache

Actually, maybe the existing logic is a reason to do the certificate lookup at startup, instead of on the first call to one of these functions. For example, a dependency could rely on where() not performing any  I/O (though I have a hard time imagining such a client).
