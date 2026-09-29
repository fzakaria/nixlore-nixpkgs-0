From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbrr: init at 0.4.0
Date: Tue, 29 Sep 2026 23:12:16 +0000
Message-ID: <557438.rc4139257116@nixpkgs.nixlore.dev>
In-Reply-To: <557438.patch.ea9dc6dec0c4@nixpkgs.nixlore.dev>
References: <557438@nixpkgs.nixlore.dev> <557438.patch.ea9dc6dec0c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557438#discussion_r4139257116
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbrr/package.nix b/pkgs/by-name/up/upbrr/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +  vendorHash = "sha256-PT86WEJbj2WxYZdxB5SyZRwO/MyWFV3wB+C/LYxK7ZU=";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  preBuild = ''
> +    mkdir -p "internal/webserver/assets"
> +    cp -R ${finalAttrs.upbrr-webui}/. "internal/webserver/assets"
> +  '';

```suggestion
  postConfigure = ''
    cp -R ${finalAttrs.passthru.upbrr-webui}/. "internal/webserver/assets"
  '';
```
The `mkdir` call was dead code.

Running in the configure phase here is semantically more correct, and it additionally means that the vendor derivation no longer depends on the frontend build. Otherwise, `overrideModAttrs` should be used.
