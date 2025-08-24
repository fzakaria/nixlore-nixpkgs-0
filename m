From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Sun, 24 Aug 2025 09:04:27 +0000
Message-ID: <436160.rc2296579337@nixpkgs.nixlore.dev>
In-Reply-To: <436160.rc2296561597@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.rc2296561597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2296579337
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmgui/package.nix b/pkgs/by-name/nm/nmgui/package.nix
> @@ -0,0 +1,119 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  python3,

Even though I have not specifically tested this, I have reviewed the package definition and I believe `python3` is okay here.

What *would* be a problem is something like:

```
    nativeBuildInputs = [ python3.pkgs.sphinx ];
```

Which would be the wrong `python3Packages.sphinx`
