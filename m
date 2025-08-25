From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] log4brains: init at 1.1.0
Date: Mon, 25 Aug 2025 15:37:23 +0000
Message-ID: <436597.rc2298448684@nixpkgs.nixlore.dev>
In-Reply-To: <436597.patch.4f65f55a3a67@nixpkgs.nixlore.dev>
References: <436597@nixpkgs.nixlore.dev> <436597.patch.4f65f55a3a67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436597#discussion_r2298448684
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/log4brains/package.nix b/pkgs/by-name/lo/log4brains/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    owner = "thomvaill";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = srcHash;
> +  };

We generally want to seperate package names (pname) and upstream repo names (src.repo) as they are distinct (in most cases). And just put them inline, there's not really any reason because of the fixpoint to have seperate bindings. It also makes it harder to override with the let bindings.
```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "log4brains";
  version = "1.1.0";
  
  src = fetchFromGitHub {
    owner = "thomvaill";
    repo = "log4brains";
    rev = "v${finalAttrs.version}";
    hash = "sha256-2EAETbICK3XSjAEoLV0KP2xeOYlw8qgctit+shMp5Qs=";
  };
```
