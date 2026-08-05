From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plover: provide `wrapPloverExes` and `withPlugins`
Date: Wed, 05 Aug 2026 22:39:03 +0000
Message-ID: <518828.rc3724564277@nixpkgs.nixlore.dev>
In-Reply-To: <518828.patch.2534dc8d69ae@nixpkgs.nixlore.dev>
References: <518828@nixpkgs.nixlore.dev> <518828.patch.2534dc8d69ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518828#discussion_r3724564277
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plover/with-plugins.nix b/pkgs/by-name/pl/plover/with-plugins.nix
> @@ -0,0 +1,4 @@
> +{ python3 }:
> +
> +selectPackages:
> +python3.pkgs.plover.wrapPloverExes (python3.withPackages (ps: [ ps.plover ] ++ selectPackages ps))

Actually I think this can probably even be a bit simpler

```suggestion
{ plover }:

selectPackages:
plover.override {
  python3Packages = (python3.withPackages (ps: [ ps.plover ] ++ selectPackages ps)).pkgs;
}
```

Gets rid of the entire wrapPloverExes stuff
