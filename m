From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_91: mark as broken on darwin
Date: Fri, 18 Jul 2025 16:19:36 +0000
Message-ID: <426430.rc2216432524@nixpkgs.nixlore.dev>
In-Reply-To: <426430@nixpkgs.nixlore.dev>
References: <426430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426430#discussion_r2216432524
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/couchdb/3.nix b/pkgs/servers/http/couchdb/3.nix
> @@ -68,6 +68,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://couchdb.apache.org";
>      license = licenses.asl20;
>      platforms = platforms.all;
> +    broken = stdenv.hostPlatform.isDarwin; # spidermonkey is broken on darwin

Imho, `couchdb3` should not be marked broken explicitly, if the reason is the broken spidermonkey. The broken error will already propagate from `spidermonkey` when trying to evaluate `couchdb3`.

```suggestion
```
