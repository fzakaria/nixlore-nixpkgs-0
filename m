From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firebase-tools: 15.1.0 -> 15.9.1
Date: Tue, 10 Mar 2026 22:01:01 +0000
Message-ID: <496997.rc2914717393@nixpkgs.nixlore.dev>
In-Reply-To: <496997.rc2914701583@nixpkgs.nixlore.dev>
References: <496997@nixpkgs.nixlore.dev> <496997.rc2914701583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496997#discussion_r2914717393
X-GitHub-Login: sarahec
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

Yes, it's needed due to a longstanding bug in firebase-tools that hasn't been fixed yet. Unclosed build error: https://github.com/firebase/firebase-tools/issues/9781

Using `node_22` for this package works around the compilation issue hence the override. (It's the only thing that has helped.)
