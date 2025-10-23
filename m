From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stellarium, qt6Packages.qxlsx: fix build and migrate stellarium to pkgs/by-name
Date: Thu, 23 Oct 2025 03:35:25 +0000
Message-ID: <454427.rc2453835259@nixpkgs.nixlore.dev>
In-Reply-To: <454427.patch.afed1365ffae@nixpkgs.nixlore.dev>
References: <454427@nixpkgs.nixlore.dev> <454427.patch.afed1365ffae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454427#discussion_r2453835259
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qxlsx/default.nix b/pkgs/development/libraries/qxlsx/default.nix
> @@ -17,6 +18,14 @@ stdenv.mkDerivation rec {
>      hash = "sha256-twOlAiLE0v7+9nWo/Gd+oiKT1umL3UnG1Xa0zDG7u7s=";
>    };
>  
> +  patches = [
> +    # Fix for Qt 6.10, can likely be removed when version bump passes v1.5.0.
> +    (fetchpatch {
> +      url = "https://github.com/QtExcel/QXlsx/commit/90d762625750c6b2c73f6cd96b633e9158aed72e.patch";

```suggestion
      url = "https://github.com/QtExcel/QXlsx/commit/90d762625750c6b2c73f6cd96b633e9158aed72e.patch?full_index=1";
```
Future-proofing to prevent hash mismatch of the patch if and when the repo holds more commits. See [here](https://github.com/NixOS/nixpkgs/issues/266556#issuecomment-1837651068) for more info.

Ah, the `hash` will require updating after the change, I’m afraid.
