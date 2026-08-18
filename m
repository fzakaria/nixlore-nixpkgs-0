From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] trailbase: init at 0.32.2
Date: Tue, 18 Aug 2026 15:21:54 +0000
Message-ID: <552737.rc3805465782@nixpkgs.nixlore.dev>
In-Reply-To: <552737.patch.8c996ba5679f@nixpkgs.nixlore.dev>
References: <552737@nixpkgs.nixlore.dev> <552737.patch.8c996ba5679f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552737#discussion_r3805465782
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trailbase/package.nix b/pkgs/by-name/tr/trailbase/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +
> +  passthru = {
> +    tests = {
> +      inherit (nixosTests) trailbase;
> +    };
> +    services.default = {
> +      imports = [ (lib.modules.importApply ./service.nix { }) ];
> +      trailbase.package = finalAttrs.finalPackage;

Should this have a `lib.mkDefault`? Just so it's possible to set `trailbase.package` to a different value without having to `lib.mkForce`.
