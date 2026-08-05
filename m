From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-client: init at 26.7.0
Date: Wed, 05 Aug 2026 21:53:01 +0000
Message-ID: <506686.rc3724331748@nixpkgs.nixlore.dev>
In-Reply-To: <506686.patch.bd9fc106bbd1@nixpkgs.nixlore.dev>
References: <506686@nixpkgs.nixlore.dev> <506686.patch.bd9fc106bbd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506686#discussion_r3724331748
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-client/package.nix b/pkgs/by-name/ac/actual-client/package.nix
> @@ -0,0 +1,163 @@
> [...]
> +
> +    # I am setting ELECTRON_FORCE_IS_PACKAGED because for some weird reason,
> +    # electron always thinks it is not packaged
> +    # (it is checking if binary name is `electron`, and if it is, electron just
> +    # assumes it is not packaged. I have no idea what I do different from other
> +    # packages)
> +    # https://github.com/electron/electron/issues/35153#issuecomment-1202718531
> +

yeah we need this because the nixpkgs electron's binary name is electron which causes it to report the app as not packaged. Usually electron expects a wrapped app to have a different executable name:

```suggestion
    # Usually electron apps have a different executable name. Since we use the nixpkgs
    # electron, it thinks it has no app packaged into it even though we do add the resources
    # for Actual. That's why we need to set ELECTRON_FORCE_IS_PACKAGED here to make it aware
```
