From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma-applet-resources-monitor: init at 3.1.1
Date: Mon, 15 Sep 2025 06:00:28 +0000
Message-ID: <443059.rc2347949684@nixpkgs.nixlore.dev>
In-Reply-To: <443059.patch.b48ae6214252@nixpkgs.nixlore.dev>
References: <443059@nixpkgs.nixlore.dev> <443059.patch.b48ae6214252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443059#discussion_r2347949684
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasma-applet-resources-monitor/package.nix b/pkgs/by-name/pl/plasma-applet-resources-monitor/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "plasma-applet-resources-monitor";
> +  version = "3.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "orblazer";
> +    repo = "plasma-applet-resources-monitor";
> +    rev = "refs/tags/v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
1. `tag` was added specifically for tagged refs
2. and `finalAttrs` usage
