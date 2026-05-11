From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] depthcharge-tools: init at 0.6.4
Date: Mon, 11 May 2026 04:54:10 +0000
Message-ID: <518867.rc3216426882@nixpkgs.nixlore.dev>
In-Reply-To: <518867.patch.273396819536@nixpkgs.nixlore.dev>
References: <518867@nixpkgs.nixlore.dev> <518867.patch.273396819536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518867#discussion_r3216426882
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthcharge-tools/package.nix b/pkgs/by-name/de/depthcharge-tools/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +python3Packages.buildPythonApplication (finalAttrs: {
> +  pname = "depthcharge-tools";
> +  version = "0.6.4";
> +  src = fetchgit {
> +    url = "https://gitlab.postmarketos.org/postmarketOS/depthcharge-tools.git";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-McnBtc0UpatKO4XBnMOHf2L8xxcrsRM/5DCbmAmfA1o=";
> +  };

```suggestion
  src = fetchFromGitLab {
    domain = "gitlab.postmarketos.org";
    owner = "postmarketOS";
    repo = "depthcharge-tools";
    tag = "v${finalAttrs.version}";
    hash = "sha256-McnBtc0UpatKO4XBnMOHf2L8xxcrsRM/5DCbmAmfA1o=";
  };
```
