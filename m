From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Sun, 24 May 2026 17:08:54 +0000
Message-ID: <482821.rc3295016349@nixpkgs.nixlore.dev>
In-Reply-To: <482821.patch.ad71265d353c@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev> <482821.patch.ad71265d353c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#discussion_r3295016349
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-extension-update/vscode_extension_update.py b/pkgs/by-name/vs/vscode-extension-update/vscode_extension_update.py
> @@ -160,6 +166,40 @@ def _get_nix_vscode_extension_src_hash(self, system: str) -> str:
> [...]
> +    def _get_nix_vscode_extension_src_hash(self, system: str) -> str:
> +        url = self.execute_command([
> +            "nix",
> +            "--extra-experimental-features",
> +            "nix-command",
> +            "eval",
> +            "--raw",
> +            "-f",

My personal preference is for persistent scripts to avoid "short" flags in favour of the more descriptive long flags
```suggestion
            "--file",
```
