From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init of AnkiPA addon for Anki as nixpkg + added self as maintainer.
Date: Sat, 18 Apr 2026 10:54:13 +0000
Message-ID: <510985.rc3105030678@nixpkgs.nixlore.dev>
In-Reply-To: <510985.patch.7afd8fbfa8e2@nixpkgs.nixlore.dev>
References: <510985@nixpkgs.nixlore.dev> <510985.patch.7afd8fbfa8e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510985#discussion_r3105030678
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/ankipa/default.nix b/pkgs/by-name/an/anki/addons/ankipa/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "warleysr";
> +    repo = "ankipa";
> +    rev = "ad2bc714715f98b392e642cac42af5e0b83959d3";
> +    hash = "sha256-fLIqLlJtX7e3Yx1gZizjAOteaIPnlthfrCjv8qn7jy8=";
> +  };
> +  patches = [ ./remove-new-languages-check.patch ];
> +  passthru.updateScript = nix-update-script { };

since there's no tags, specify it in the updater script
```suggestion
  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version=branch" ];
  };
```
