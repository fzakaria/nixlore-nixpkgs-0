From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgba: fix cmake 4 for mgba
Date: Wed, 08 Oct 2025 21:15:35 +0000
Message-ID: <449851.rc2415054075@nixpkgs.nixlore.dev>
In-Reply-To: <449851.patch.41f7858f5520@nixpkgs.nixlore.dev>
References: <449851@nixpkgs.nixlore.dev> <449851.patch.41f7858f5520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449851#discussion_r2415054075
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mg/mgba/package.nix b/pkgs/by-name/mg/mgba/package.nix
> @@ -71,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optionals stdenv.hostPlatform.isLinux [ qtwayland ];
>  
>    cmakeFlags = [
> +    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")

a lil reminder for the maintainers
```suggestion
    # TODO: drop in the next version bump
    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
```
