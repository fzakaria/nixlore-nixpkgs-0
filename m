From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] memos: 0.25.2 -> 0.25.3
Date: Sat, 06 Dec 2025 15:01:48 +0000
Message-ID: <466674.rc2594984900@nixpkgs.nixlore.dev>
In-Reply-To: <466674.rc2594780062@nixpkgs.nixlore.dev>
References: <466674@nixpkgs.nixlore.dev> <466674.rc2594780062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466674#discussion_r2594984900
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/memos/package.nix b/pkgs/by-name/me/memos/package.nix
> @@ -52,7 +52,7 @@ let
>  
>      outputHashMode = "recursive";
>      outputHashAlgo = "sha256";
> -    outputHash = "sha256-j9jBxhDi1COowOh5sDjOuVJdHf2/RSwZ0cQUD/j2jt0=";
> +    outputHash = "sha256-im9eVhsJ7sIxdYPugUP5Gi/ugr4I1c8aa3UzuArOxp8=";

```
$ nix build --rebuild .#memos.memos-protobuf-gen
error: hash mismatch in fixed-output derivation '/nix/store/ck587lhv1dvk2j7hi7j3xmhgv0zis26d-memos-protobuf-gen-0.25.3.drv':
         specified: sha256-im9eVhsJ7sIxdYPugUP5Gi/ugr4I1c8aa3UzuArOxp8=
            got:    sha256-MkxZo0tMIQQCni4gW+EDGpzb6C4T/d0A5nDTodhIMPY=
```
Yep, it seems protobuf isn't as deterministic as we wish it to be (i built this pr a week ago and it worked).
I will try to get a diff to see whats not working
