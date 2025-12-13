From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-plugin-update: updated plugin versioning; vimPlugins: update on 2025-12-15
Date: Sat, 13 Dec 2025 17:11:57 +0000
Message-ID: <470251.rc2616420693@nixpkgs.nixlore.dev>
In-Reply-To: <470251.rc2616411937@nixpkgs.nixlore.dev>
References: <470251@nixpkgs.nixlore.dev> <470251.rc2616411937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470251#discussion_r2616420693
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
> @@ -204,6 +245,36 @@ def latest_commit(self) -> tuple[str, datetime]:
>              updated = datetime.strptime(updated_tag.text, "%Y-%m-%dT%H:%M:%SZ")
>              return Path(str(url.path)).name, updated
>  
> +    @retry(urllib.error.URLError, tries=4, delay=3, backoff=2)
> +    def get_latest_tag(self) -> str | None:
> +        try:
> +            tags_url = f"https://api.github.com/repos/{self.owner}/{self.repo}/tags?per_page=1"

Looks like https://github.com/desktop/desktop/issues/3090 they shouldn't support anything like that? https://github.com/Azure/Enterprise-Scale/issues/527 has some more detail

> 
> Edit: Also, I noticed this while looking into this Issue:
> 
> [desktop/app/src/ui/add-repository/sanitized-repository-name.ts](https://github.com/desktop/desktop/blob/d8e79651a71a0bb72878b6ed465349712be845dd/app/src/ui/add-repository/sanitized-repository-name.ts#L1-L4)
> 
> Lines 1 to 4 in [d8e7965](https://github.com/desktop/desktop/commit/d8e79651a71a0bb72878b6ed465349712be845dd)
>  /** Sanitize a proposed repository name by replacing illegal characters. */ 
>  export function sanitizedRepositoryName(name: string): string { 
>    return name.replace(/[^\w.-]/g, '-') 
>  } 
> 
> It seems that GitHub.com allows repository names to have _ in addition to ., -, and the a-z 0-9 characters. The sanitization function filters out _. However, it appears GitHub.com does not. I don't see a documented reason in this file, so I was curious if there's some sort of other compatibility issue here.
