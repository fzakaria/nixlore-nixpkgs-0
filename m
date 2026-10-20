From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioipp: init at 0.20.0
Date: Tue, 20 Oct 2026 10:34:58 +0000
Message-ID: <573004.rc4324010986@nixpkgs.nixlore.dev>
In-Reply-To: <573004.patch.cdae67a3aa4b@nixpkgs.nixlore.dev>
References: <573004@nixpkgs.nixlore.dev> <573004.patch.cdae67a3aa4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573004#discussion_r4324010986
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioipp/default.nix b/pkgs/development/python-modules/aioipp/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    tag = finalAttrs.version;
> +    hash = "sha256-ircGvIr4GXGdCc1EL5EZQde+/MGf+8gggEm4lmuyfOo=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"'
> +  '';

```suggestion
  nativeBuildInputs = [ pyprojectVersionPatchHook ];
```
