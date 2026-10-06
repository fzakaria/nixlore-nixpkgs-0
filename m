From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karedi: init at 1.8.0
Date: Tue, 06 Oct 2026 10:32:39 +0000
Message-ID: <513801.rc4194221006@nixpkgs.nixlore.dev>
In-Reply-To: <513801.patch.17bfba7de5e2@nixpkgs.nixlore.dev>
References: <513801@nixpkgs.nixlore.dev> <513801.patch.17bfba7de5e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513801#discussion_r4194221006
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karedi/package.nix b/pkgs/by-name/ka/karedi/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  openjfx17,
> +  gtk3,
> +  wrapGAppsHook3,
> +  glib,
> +  mesa,
> +}:
> +
> +maven.buildMavenPackage rec {

Current preference is to use the `finalAttrs` style rather than `rec`, for ease of downstream overriding, so this would become 

```nix
maven.buildMavenPackage (finalAttrs: {
  src = fetchFromGitHub {
    tag = "v${finalAttrs.version}";
    ...
  };
  ... 
})
```
