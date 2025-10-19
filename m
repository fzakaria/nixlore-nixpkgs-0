From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mrs-update-script: init at 1.0.0
Date: Sun, 19 Oct 2025 19:49:27 +0000
Message-ID: <445928.rc2443463131@nixpkgs.nixlore.dev>
In-Reply-To: <445928.patch.7f7c9755eb44@nixpkgs.nixlore.dev>
References: <445928@nixpkgs.nixlore.dev> <445928.patch.7f7c9755eb44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445928#discussion_r2443463131
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mr/mrs-update-script/updater/__init__.py b/pkgs/by-name/mr/mrs-update-script/updater/__init__.py
> @@ -0,0 +1,65 @@
> [...]
> +REGEX_HASH = re.compile("hash = \\\"(.*?)\\\"")
> +
> +def to_sri_hash(algorithm: str, data: str) -> str:
> +    """Converts a hash from an algorithm and hex string to an SRI hash."""
> +    data = bytes.fromhex(data)
> +    data = b64encode(data)
> +    data = data.decode("ascii")
> +    return f"{algorithm}-{data}".strip()

We should exec nix for that to not replicate it's functionality.
