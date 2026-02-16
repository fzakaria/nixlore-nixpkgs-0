From: "CodeF53" <CodeF53@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godsvg: init at 1.0-alpha14
Date: Mon, 16 Feb 2026 03:41:38 +0000
Message-ID: <455707.rc2810524453@nixpkgs.nixlore.dev>
In-Reply-To: <455707.patch.7472c4fcf6f3@nixpkgs.nixlore.dev>
References: <455707@nixpkgs.nixlore.dev> <455707.patch.7472c4fcf6f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455707#discussion_r2810524453
X-GitHub-Login: CodeF53
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/godsvg/package.nix b/pkgs/by-name/go/godsvg/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    makeWrapper ${godot_4_5}/bin/godot4 $out/bin/godsvg \
> +    --add-flag "--main-pack" \
> +    --add-flag "$out/share/godsvg/godsvg.pck"
> +
> +    mkdir -p $out/share/applications/

`install -D` on line 59 implicitly creates this directory
```diff
- mkdir -p $out/share/applications/
```
