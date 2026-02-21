From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsmb2: init at 6.2
Date: Sat, 21 Feb 2026 00:15:55 +0000
Message-ID: <492526.rc2835566377@nixpkgs.nixlore.dev>
In-Reply-To: <492526.patch.9c3648292120@nixpkgs.nixlore.dev>
References: <492526@nixpkgs.nixlore.dev> <492526.patch.9c3648292120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492526#discussion_r2835566377
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsmb2/package.nix b/pkgs/by-name/li/libsmb2/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "libsmb2";
> +  version = "6.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "sahlberg";
> +    repo = "libsmb2";
> +    tag = "${finalAttrs.pname}-${finalAttrs.version}";

```suggestion
    tag = "libsmb2-${finalAttrs.version}";
```
use pname like this is an antipattern. it will break if anyone overrides pname
