From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-id: 2.12.0 -> 2.13.0
Date: Sat, 15 Aug 2026 10:40:07 +0000
Message-ID: <550209.rc3789201481@nixpkgs.nixlore.dev>
In-Reply-To: <550209.patch.fbf60643de88@nixpkgs.nixlore.dev>
References: <550209@nixpkgs.nixlore.dev> <550209.patch.fbf60643de88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550209#discussion_r3789201481
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
> @@ -43,6 +43,9 @@ buildGo127Module (finalAttrs: {
>  
>    # required for TestIsURLPrivate
>    __darwinAllowLocalNetworking = finalAttrs.finalPackage.doCheck;
> +  # many tests time out on darwin when waiting for 127.0.0.1 even with `__darwinAllowLocalNetworking = true`
> +  # caused by `quic.DialAddr` of `quic-go`
> +  doCheck = !stdenvNoCC.hostPlatform.isDarwin;

Thanks @phanirithvij for finding this, the final changes could look something like this but feel free to adjust on the wording:
```suggestion
  # many tests time out on darwin when waiting for 127.0.0.1 with only `__darwinAllowLocalNetworking = true`
  # caused by `quic.DialAddr` of `quic-go`, works after loosening the sandbox
  __darwinAllowLocalNetworking = finalAttrs.finalPackage.doCheck;
  sandboxProfile = lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
    (allow network* (remote ip "*:*"))
  '';
```
