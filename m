From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wesnoth-devel: init at 1.19.16.1
Date: Sat, 18 Oct 2025 10:10:26 +0000
Message-ID: <453173.rc2442000852@nixpkgs.nixlore.dev>
In-Reply-To: <453173@nixpkgs.nixlore.dev>
References: <453173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453173#discussion_r2442000852
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wesnoth-devel/package.nix b/pkgs/by-name/we/wesnoth-devel/package.nix
> @@ -0,0 +1,7 @@
> +{
> +  wesnoth,
> +}:
> +
> +wesnoth.override {

We don't use overrides for this in nixpkgs itself. Instead, add this to all-packages.nix and remove the wesnoth-devel directory again:

```
wesnoth-devel = callPackage ../by-name/we/wesnoth/package.nix { enableDevel = true; };
```
