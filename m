From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeal: fix build in aarch64-darwin
Date: Tue, 14 Apr 2026 18:30:41 +0000
Message-ID: <509581.rc3081605306@nixpkgs.nixlore.dev>
In-Reply-To: <509581.patch.f4b2fb6091a7@nixpkgs.nixlore.dev>
References: <509581@nixpkgs.nixlore.dev> <509581.patch.f4b2fb6091a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509581#discussion_r3081605306
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zeal/package.nix b/pkgs/by-name/ze/zeal/package.nix
> @@ -23,6 +24,16 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-FGg89bluN2IJJtkjwPa6dC83CBLdOr+LW5ArUKp4awk=";
>    };
>  
> +  patches = lib.optionals stdenv.hostPlatform.isDarwin [

```suggestion
  patches = [
```

Apply the patch unconditionally.
