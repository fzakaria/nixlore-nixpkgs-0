From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ostui: init at 1.0.4
Date: Mon, 08 Sep 2025 19:02:14 +0000
Message-ID: <440684.rc2331119343@nixpkgs.nixlore.dev>
In-Reply-To: <440684.patch.e4a2bc9fa778@nixpkgs.nixlore.dev>
References: <440684@nixpkgs.nixlore.dev> <440684.patch.e4a2bc9fa778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440684#discussion_r2331119343
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/ostui/package.nix b/pkgs/by-name/os/ostui/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  src = fetchFromSourcehut {
> +    owner = "~ser";
> +    repo = "ostui";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-SSSvWrRUb3F+rSugrQzbJz13AxF4RVkldjuClIP1v78=";
> +  };
> +

This patches the source to fix the macOS build failures:

```suggestion

  # Remove once upstream has released a new version containing a fix for https://todo.sr.ht/~ser/ostui/3 
  postPatch = lib.optionalString stdenv.isDarwin ''
    substituteInPlace remote/mpmedia_mac.go \
      --replace-fail 'SeekAbsolute(positionSeconds)' 'SeekAbsolute(int(positionSeconds))'
  '';
```
