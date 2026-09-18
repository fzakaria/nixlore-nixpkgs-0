From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailspring: 1.23.0 -> 1.25.0
Date: Fri, 18 Sep 2026 03:15:37 +0000
Message-ID: <564210.rc4043500047@nixpkgs.nixlore.dev>
In-Reply-To: <564210.patch.a0a518afbd84@nixpkgs.nixlore.dev>
References: <564210@nixpkgs.nixlore.dev> <564210.patch.a0a518afbd84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564210#discussion_r4043500047
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mailspring/mailsync.nix b/pkgs/by-name/ma/mailspring/mailsync.nix
> @@ -84,25 +84,23 @@ stdenv.mkDerivation {
>        CXXFLAGS = FLAGS;
>      };
>  
> +  cmakeFlags = [
> +    "-DETPAN_LIB=${mailspring-libetpan}/lib/libetpan${stdenv.hostPlatform.extensions.sharedLibrary}"

Nitpick:

```suggestion
    (lib.cmakeFeature "ETPAN_LIB" "${mailspring-libetpan}/lib/libetpan${stdenv.hostPlatform.extensions.sharedLibrary}")
```
