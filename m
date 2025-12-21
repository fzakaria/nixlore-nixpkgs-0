From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] subconverter: init at 0.9.0-unstable-2025-11-08
Date: Sun, 21 Dec 2025 04:01:20 +0000
Message-ID: <472539.rc2637529189@nixpkgs.nixlore.dev>
In-Reply-To: <472539.patch.35c9a6e7734f@nixpkgs.nixlore.dev>
References: <472539@nixpkgs.nixlore.dev> <472539.patch.35c9a6e7734f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472539#discussion_r2637529189
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcron/package.nix b/pkgs/by-name/li/libcron/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  version = "1.3.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "PerMalmberg";
> +    repo = "libcron";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-j3wHdOx25RgAarXe598rJhg7aHSrk71F8u6hYazXHYo=";
> +    fetchSubmodules = true;

`hash` is affected by `fetchSubmodules` so I'd recommend:

```suggestion
    fetchSubmodules = true;
    hash = "sha256-j3wHdOx25RgAarXe598rJhg7aHSrk71F8u6hYazXHYo=";
```

###### Not required for approval.  Accept or dismiss at your own discretion. (See also https://github.com/NixOS/nixpkgs/issues/387072)
