From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pizauth: backport platform-verifier support commit and bump webpki
Date: Thu, 22 Oct 2026 09:36:22 +0000
Message-ID: <576950.rc4346753913@nixpkgs.nixlore.dev>
In-Reply-To: <576950.rc4346743856@nixpkgs.nixlore.dev>
References: <576950@nixpkgs.nixlore.dev> <576950.rc4346743856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576950#discussion_r4346753913
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pizauth/package.nix b/pkgs/by-name/pi/pizauth/package.nix
> @@ -18,7 +19,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  cargoPatches = [
> +    # TODO: Remove once included upstream.
> +    (fetchpatch2 {
> +      name = "platform-verifier-support.patch";
> +      url = "https://github.com/ltratt/pizauth/commit/7baf8abd94c66a102ad2a5e587b1e46dcf48ec5c.patch?full_index=1";
> +      hash = "sha256-/Q96fvfVT85v3/iXVQdGvGrbZPamDg8oEa/3/84Anhw=";
> +    })
> +    # TODO: Remove once upstream updates or drops webpki-roots.

But actually, maybe:

```suggestion
    # TODO: Remove once upstream updates or drops webpki-roots, see:
    # https://github.com/ltratt/pizauth/issues/103
```
