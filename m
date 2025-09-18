From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mkCoqDerivation: add support for release.<version>.hash
Date: Thu, 18 Sep 2025 04:20:56 +0000
Message-ID: <443726.rc2357471073@nixpkgs.nixlore.dev>
In-Reply-To: <443726.patch.f289f9c97f51@nixpkgs.nixlore.dev>
References: <443726@nixpkgs.nixlore.dev> <443726.patch.f289f9c97f51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443726#discussion_r2357471073
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/coq/meta-fetch/default.nix b/pkgs/build-support/coq/meta-fetch/default.nix
> @@ -140,11 +151,11 @@ switch arg [
> [...]
> -        rv = release.${v} // {
> -          inherit sha256;
> -        };
> +        givenHash = release.${v}.hash or "";
> +        hash = if givenHash == "" then fakeHash else givenHash;
> +        givenSha256 = release.${v}.sha256 or "";
> +        sha256 = if givenSha256 == "" then fakeSha256 else givenSha256;
> +        rv = release.${v} // (if release.${v} ? hash then { inherit hash; } else { inherit sha256; });

I don’t understand the logic here. It seems that `{ hash = fakeHash; }` is never used and `{ sha256 = fakesha256; }` is preferred.

I’d rather see something as follows:

~~~
let
r = release.${v};
h =
if hasAttr "hash" r then
  if hasAttr "sha256" r then throw "…" else
    { hash = if r.hash == "" then fakeHash else r.hash }
else
  if r.sha256 or "" != "" then { inherit (r) sha256; } else { hash = fakeHash; };
rv = r // h;
~~~
