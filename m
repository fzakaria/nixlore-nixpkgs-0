From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firebase-tools: 15.1.0 -> 15.9.1
Date: Tue, 10 Mar 2026 23:17:22 +0000
Message-ID: <496997.rc2915007189@nixpkgs.nixlore.dev>
In-Reply-To: <496997.rc2914701583@nixpkgs.nixlore.dev>
References: <496997@nixpkgs.nixlore.dev> <496997.rc2914701583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496997#discussion_r2915007189
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firebase-tools/package.nix b/pkgs/by-name/fi/firebase-tools/package.nix
> @@ -3,23 +3,30 @@
> [...]
>  
> -buildNpmPackage rec {
> +let
> +  # https://github.com/firebase/firebase-tools/issues/9781
> +  buildNpmPackage' = buildNpmPackage.override {
> +    nodejs = nodejs_22;
> +  };
> +in

I understand that nodejs_22 is needed; I mean that you can remove the let binding and `buildNpmPackage.override` and instead simply set `nodejs = nodejs_22;` in the attribute set passed to `buildNpmPackage` (as shown in the other two comments).
