From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rimsort: add update script
Date: Sat, 11 Oct 2025 04:15:33 +0000
Message-ID: <447734.rc2422459345@nixpkgs.nixlore.dev>
In-Reply-To: <447734.patch.67b6dc833209@nixpkgs.nixlore.dev>
References: <447734@nixpkgs.nixlore.dev> <447734.patch.67b6dc833209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447734#discussion_r2422459345
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rimsort/package.nix b/pkgs/by-name/ri/rimsort/package.nix
> @@ -50,6 +52,7 @@ in
>  stdenv.mkDerivation {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```

and then in `unpackPhase`, reference `${src}` as `${finalAttrs.src}`. otherwise, it's going to be extra confusing for anyone who tries to `rimsort.overrideAttrs { src = ... }`.
