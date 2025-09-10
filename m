From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quartz-wm: 1.3.1 -> 1.3.2; modernize
Date: Wed, 10 Sep 2025 07:37:46 +0000
Message-ID: <435463.rc2335850466@nixpkgs.nixlore.dev>
In-Reply-To: <435463.patch.4a3a6d3c8f50@nixpkgs.nixlore.dev>
References: <435463@nixpkgs.nixlore.dev> <435463.patch.4a3a6d3c8f50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435463#discussion_r2335850466
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/quartz-wm/default.nix b/pkgs/servers/x11/quartz-wm/default.nix
> @@ -1,39 +1,47 @@
> [...]
> -  src = fetchurl {
> -    url = "http://xquartz-dl.macosforge.org/src/quartz-wm-${version}.tar.xz";
> -    sha256 = "1j8zd3p7rhay1s3sxq6anw78k5s59mx44xpqla2ianl62346a5g9";
> +  version = "1.3.2";
> +
> +  src = fetchgit {
> +    url = "https://gitlab.freedesktop.org/xorg/app/quartz-wm.git";
> +    tag = "quartz-wm-${finalAttrs.version}";

Could make use of fetchFromGitLab

```suggestion
  src = fetchFromGitLab {
    domain = "gitlab.freedesktop.org";
    group = "xorg";
    owner = "app";
    repo = "quartz-wm";
    tag = "quartz-wm-${finalAttrs.version}";
```
