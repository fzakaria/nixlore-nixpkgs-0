From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdarr: 2.58.02 -> 2.66.01
Date: Thu, 26 Mar 2026 20:41:19 +0000
Message-ID: <495458.rc2997558977@nixpkgs.nixlore.dev>
In-Reply-To: <495458.patch.860da1ba421e@nixpkgs.nixlore.dev>
References: <495458@nixpkgs.nixlore.dev> <495458.patch.860da1ba421e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495458#discussion_r2997558977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tdarr/common.nix b/pkgs/tools/misc/tdarr/common.nix
> @@ -160,9 +160,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    postInstall = ''
>      makeWrapper $out/share/${pname}/${componentName} $out/bin/${pname} ${commonWrapperArgs}
> -  ''
> -  # TODO: Check on each update to see if the Tdarr_Node_tray gets re-added to the aarch64-linux build. Reach out to upstream?
> -  + lib.optionalString (stdenv.hostPlatform.system != "aarch64-linux") ''
> +
> +    # * 4/3/2026: The tray application has been readded to linux arm64.

```suggestion
```
We do not want to keep a comment about a previous, removed work around
