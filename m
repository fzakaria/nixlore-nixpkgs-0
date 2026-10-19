From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grimoire-deadlock: init at 1.35.1
Date: Mon, 19 Oct 2026 21:12:14 +0000
Message-ID: <519608.rc4318921939@nixpkgs.nixlore.dev>
In-Reply-To: <519608.patch.66776d3bcaa3@nixpkgs.nixlore.dev>
References: <519608@nixpkgs.nixlore.dev> <519608.patch.66776d3bcaa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519608#discussion_r4318921939
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grimoire-deadlock/package.nix b/pkgs/by-name/gr/grimoire-deadlock/package.nix
> @@ -0,0 +1,199 @@
> [...]
> +  '';
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "grimoire-deadlock";
> +  version = packageJson.version;
> +
> +  src = grimoire-src;
> +  postUnpack = siblingPostUnpack;

```suggestion

  postUnpack = ''
    cp -r ${social-src} "$(dirname "$sourceRoot")/grimoire-social"
    chmod -R u+w "$(dirname "$sourceRoot")/grimoire-social" "$sourceRoot"
  '';
```
