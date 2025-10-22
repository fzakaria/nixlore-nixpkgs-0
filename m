From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firm: init at 0.5.0
Date: Wed, 22 Oct 2025 12:38:04 +0000
Message-ID: <454086.rc2451946758@nixpkgs.nixlore.dev>
In-Reply-To: <454086.rc2448581852@nixpkgs.nixlore.dev>
References: <454086@nixpkgs.nixlore.dev> <454086.rc2448581852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454086#discussion_r2451946758
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firm/package.nix b/pkgs/by-name/fi/firm/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Text-based work management system for technologists";
> +    homepage = "https://github.com/42futures/firm";
> +    changelog = "https://github.com/42futures/firm/blob/${finalAttrs.src.tag}/CHANGES.md";

Emmm, I don't know much.
If I'm wrong, please correct me.

In `CHANGES.md`, `version` is used more regularly than `src.tag`.
```shell
$ git log
commit b24ce2d8c1bf7ec3a205b2caff1fcd27c7dd8ec4 (grafted, HEAD -> master, upstream/master, upstream/HEAD)
Author: Yohann Boniface <edhyjox@gmail.com>
Date:   2025-10-22 12:31:27 +0000

    python3Packages.copier: 9.10.2 -> 9.10.3 (#453087)


$ rg -c -F '${finalAttrs.src.tag}/CHAN' | awk -F: '{sum += $2} END {print sum}'
45


$ rg -c -F '${finalAttrs.version}/CHAN' | awk -F: '{sum += $2} END {print sum}'
291
```
