From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] katifetch: init at 13.1
Date: Sun, 08 Mar 2026 17:15:04 +0000
Message-ID: <497735.rc2902141563@nixpkgs.nixlore.dev>
In-Reply-To: <497735.patch.5b5e284d7d55@nixpkgs.nixlore.dev>
References: <497735@nixpkgs.nixlore.dev> <497735.patch.5b5e284d7d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497735#discussion_r2902141563
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/katifetch/package.nix b/pkgs/by-name/ka/katifetch/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "katifetch";
> +  version = "13.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "ximimoments";
> +    repo = "katifetch";
> +    rev = "13.1";

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "katifetch";
  version = "13.1";

  src = fetchFromGitHub {
    owner = "ximimoments";
    repo = "katifetch";
    tag = finalAttrs.version;
```
