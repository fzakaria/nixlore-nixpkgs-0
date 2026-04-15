From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: update on 2026-04-15
Date: Wed, 15 Apr 2026 17:08:29 +0000
Message-ID: <510357.rc3088134534@nixpkgs.nixlore.dev>
In-Reply-To: <510357.r4115423381@nixpkgs.nixlore.dev>
References: <510357@nixpkgs.nixlore.dev> <510357.r4115423381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510357#discussion_r3088134534
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
> @@ -227,7 +227,8 @@ def url(self, path: str) -> str:
>      @retry(urllib.error.URLError, tries=4, delay=3, backoff=2)
>      def has_submodules(self) -> bool:
>          try:
> -            req = make_request(self.url(f"blob/{self.branch}/.gitmodules"), self.token)
> +            api_url = f"https://api.github.com/repos/{self.owner}/{self.repo}/contents/.gitmodules?ref={self.branch}"
> +            req = make_request(api_url, self.token)

`has_submodules()` now calls the GitHub REST API `contents/.gitmodules`, which is heavily rate-limited without authentication (60 req/hour). Since this check runs for every repo during updates, running without `--github-token` will likely fail due to API rate limiting. Consider keeping the previous non-API check as the unauthenticated fallback, and only using the API endpoint when a token is configured (or add explicit handling/backoff for API rate-limit responses).
```suggestion
            if self.token:
                api_url = f"https://api.github.com/repos/{self.owner}/{self.repo}/contents/.gitmodules?ref={self.branch}"
                req = make_request(api_url, self.token)
            else:
                raw_url = f"https://raw.githubusercontent.com/{self.owner}/{self.repo}/{self.branch}/.gitmodules"
                req = urllib.request.Request(raw_url)
```
