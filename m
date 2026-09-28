From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] grimmory,nixos/grimmory: init at 3.5.0, init module
Date: Mon, 28 Sep 2026 11:20:46 +0000
Message-ID: <549682.rc4121533271@nixpkgs.nixlore.dev>
In-Reply-To: <549682.patch.26e7d0961ce4@nixpkgs.nixlore.dev>
References: <549682@nixpkgs.nixlore.dev> <549682.patch.26e7d0961ce4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549682#discussion_r4121533271
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grimmory/package.nix b/pkgs/by-name/gr/grimmory/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +
> +  passthru.updateScript = writeShellScript "update-grimmory" ''
> +    ${lib.getExe nix-update} grimmory --src-only
> +    ${lib.getExe nix-update} --subpackage grimmory-frontend grimmory --no-src
> +    $(nix-build -A grimmory.mitmCache.updateScript)
> +  '';
> +
> +  passthru.src = src;

```suggestion
```
