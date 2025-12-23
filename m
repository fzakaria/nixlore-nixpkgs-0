From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chartdb: init at 1.19.0
Date: Tue, 23 Dec 2025 01:49:32 +0000
Message-ID: <473469.rc2641692089@nixpkgs.nixlore.dev>
In-Reply-To: <473469.rc2641682756@nixpkgs.nixlore.dev>
References: <473469@nixpkgs.nixlore.dev> <473469.rc2641682756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473469#discussion_r2641692089
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chartdb/package.nix b/pkgs/by-name/ch/chartdb/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  nodejs_24,
> +}:
> +let
> +  name = "chartdb";
> +  version = "1.19.0"; # https://github.com/chartdb/chartdb/releases
> +in
> +buildNpmPackage {
> +  pname = name;

Those variables are not only used once, and [`rec` is borderline anti-pattern](https://nix.dev/guides/best-practices.html#recursive-attribute-set-rec) but if a reviewer explicitly ask me to use `rec` instead, I will
