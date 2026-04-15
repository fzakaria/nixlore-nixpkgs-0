From: "rudenkornk" <rudenkornk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: update on 2026-04-15
Date: Wed, 15 Apr 2026 17:12:16 +0000
Message-ID: <510357.rc3088153509@nixpkgs.nixlore.dev>
In-Reply-To: <510357.rc3088134534@nixpkgs.nixlore.dev>
References: <510357@nixpkgs.nixlore.dev> <510357.rc3088134534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510357#discussion_r3088153509
X-GitHub-Login: rudenkornk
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

Change removed
