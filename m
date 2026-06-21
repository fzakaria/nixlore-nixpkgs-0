From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopher64: 1.0.17 -> 1.1.20
Date: Sun, 21 Jun 2026 14:54:28 +0000
Message-ID: <533592.rc3448604200@nixpkgs.nixlore.dev>
In-Reply-To: <533592.patch.229d459e140e@nixpkgs.nixlore.dev>
References: <533592@nixpkgs.nixlore.dev> <533592.patch.229d459e140e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533592#discussion_r3448604200
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopher64/package.nix b/pkgs/by-name/go/gopher64/package.nix
> @@ -1,100 +1,152 @@
> [...]
> +  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    install_name_tool -add_rpath "${
> +      lib.makeLibraryPath [ moltenvk ]
> +    }" $out/Applications/Gopher64.app/Contents/MacOS/gopher64
> +  '';
> +
> +  # Error: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
> +  doInstallCheck = !stdenv.hostPlatform.isDarwin;

Do we know what it's trying to do that's not permitted?
Or maybe was it fixed in the recent darwin changes?
