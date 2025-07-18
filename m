From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_91: mark as broken on darwin
Date: Fri, 18 Jul 2025 16:51:26 +0000
Message-ID: <426430.rc2216485537@nixpkgs.nixlore.dev>
In-Reply-To: <426430.rc2216432524@nixpkgs.nixlore.dev>
References: <426430@nixpkgs.nixlore.dev> <426430.rc2216432524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426430#discussion_r2216485537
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

Neither of this makes sense, I think. If `couchdb3` claims to support darwin, it should have the platform listed. If you can't find any other reason than a dependency being broken, it should not be marked as broken itself.

Once spidermonkey is fixed for darwin, you'll want to automatically start building couchdb3 for darwin as well. It serves nobody to have to *try* and unbreak the package manually - only to find that nothing is broken. If it's still broken afterwards, *then* you have a reason to mark it as broken.

Or put differently: The `meta.broken` metadata should always be in the "right" place. Information about `spidermonkey` being broken is wrong in `couchdb3`.
