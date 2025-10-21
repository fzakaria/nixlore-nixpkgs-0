From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.fcitx5-qt: fix build for Qt 6.10
Date: Tue, 21 Oct 2025 23:20:06 +0000
Message-ID: <454184.rc2449951661@nixpkgs.nixlore.dev>
In-Reply-To: <454184.patch.b208b07fd098@nixpkgs.nixlore.dev>
References: <454184@nixpkgs.nixlore.dev> <454184.patch.b208b07fd098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454184#discussion_r2449951661
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
> @@ -25,6 +26,22 @@ stdenv.mkDerivation rec {
>      hash = "sha256-JhmaAAJ1fevCPItVnneUCAalnDDaCjjkAl9QRhSkBk4=";
>    };
>  
> +  patches = [
> +    # TODO: remove on next release
> +    (fetchpatch2 {
> +      url = "https://github.com/fcitx/fcitx5-qt/commit/46a07a85d191fd77a1efc39c8ed43d0cd87788d2.patch";

```suggestion
      url = "https://github.com/fcitx/fcitx5-qt/commit/46a07a85d191fd77a1efc39c8ed43d0cd87788d2.patch?full_index=1";
```
Same for the other patches, and double check if the hashes change.
