From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gkc: init at 0.6.0
Date: Thu, 16 Jul 2026 10:29:17 +0000
Message-ID: <507538.rc3594638394@nixpkgs.nixlore.dev>
In-Reply-To: <507538.patch.70d9b953aeec@nixpkgs.nixlore.dev>
References: <507538@nixpkgs.nixlore.dev> <507538.patch.70d9b953aeec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507538#discussion_r3594638394
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gk/gkc/package.nix b/pkgs/by-name/gk/gkc/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "gkc";
> +  version = "0.6.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "tammet";
> +    repo = "gkc";
> +    tag = "v0.6.0";

```suggestion
    tag = "v${finalAttrs.version}";
```
To avoid duplicating the version data. You also need to apply the finalAttrs pattern for this
