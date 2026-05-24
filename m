From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Sun, 24 May 2026 17:11:15 +0000
Message-ID: <482821.rc3295019274@nixpkgs.nixlore.dev>
In-Reply-To: <482821.patch.ad71265d353c@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev> <482821.patch.ad71265d353c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#discussion_r3295019274
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-extension-update/vscode_extension_update.py b/pkgs/by-name/vs/vscode-extension-update/vscode_extension_update.py
> @@ -160,6 +166,40 @@ def _get_nix_vscode_extension_src_hash(self, system: str) -> str:
> [...]
> +        return self._prefetch_url_sri(url)
> +
> +    def _fetch_signature_hash(self, version: str, target_platform: Optional[str] = None) -> Optional[str]:
> +        """
> +        Fetches the signature hash for an extension version from the VS Code Marketplace.
> +        Returns the SRI hash or None if fetch fails.
> +        """
> +        platform_suffix = f"?targetPlatform={target_platform}" if target_platform else ""

This is fragile if it is possible that a target_platform string could ever contain URI syntax chars. Unlikely, but best practice would be to build the query parameter string using a URI library, or at least URI-escape the value.

Not blocking here.
