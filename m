From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] amule: 3.0.1 -> 3.1.0; amule-api: init
Date: Fri, 02 Oct 2026 19:21:46 +0000
Message-ID: <568736.rc4169046640@nixpkgs.nixlore.dev>
In-Reply-To: <568736.patch.7eed8d2b903c@nixpkgs.nixlore.dev>
References: <568736@nixpkgs.nixlore.dev> <568736.patch.7eed8d2b903c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568736#discussion_r4169046640
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amule/package.nix b/pkgs/by-name/am/amule/package.nix
> @@ -44,31 +48,43 @@ let
> [...]
>    };
>  
> +  patches = [
> +    # https://github.com/amule-org/amule/pull/1711, remove once it reaches the next release
> +    (fetchpatch {
> +      name = "amuleapi-kad-bootstrap-byte-order.patch";
> +      url = "https://github.com/amule-org/amule/commit/79ffe3ad9d4ec526ab4338c9ee4a4cd5abb60bde.patch";
> +      hash = "sha256-TjbuzjqH/2Gf+2WfgD1AK4YNWNZb26mjyepXZkT/vUg=";

nitpick: Could we use `fetchpatch2` and append `?full_index=1`? `fetchpatch2` uses newer patchutils, and full-length object hashes prevent abbreviated hashes from changing as the upstream repository grows.

```suggestion
    (fetchpatch2 {
      name = "amuleapi-kad-bootstrap-byte-order.patch";
      url = "https://github.com/amule-org/amule/commit/79ffe3ad9d4ec526ab4338c9ee4a4cd5abb60bde.patch?full_index=1";
      hash = "sha256-TjbuzjqH/2Gf+2WfgD1AK4YNWNZb26mjyepXZkT/vUg=";
```
