From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Vscode 1.110
Date: Wed, 04 Mar 2026 21:43:42 +0000
Message-ID: <496708.rc2886289757@nixpkgs.nixlore.dev>
In-Reply-To: <496708.patch.1ac2f8781f65@nixpkgs.nixlore.dev>
References: <496708@nixpkgs.nixlore.dev> <496708.patch.1ac2f8781f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496708#discussion_r2886289757
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
> @@ -67,7 +71,7 @@ buildVscode {
>  
>    src = fetchurl {
>      name = "VSCode_${version}_${plat}.${archive_fmt}";

`name` is still based on `${version}` while the actual downloaded artifact is keyed by `${downloadVersion}`. When `version` is `X.Y` this produces an internal filename that doesn’t match the URL version (`X.Y.0`), which can be confusing during debugging/logging; consider switching the `name` to use `${downloadVersion}` (or alternatively keep `version` normalized to `X.Y.Z` and drop the mismatch).
```suggestion
    name = "VSCode_${downloadVersion}_${plat}.${archive_fmt}";
```
