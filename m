From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steamvr-linux-fixes: init at 0.1.3
Date: Fri, 27 Mar 2026 23:21:23 +0000
Message-ID: <503456.rc3003644904@nixpkgs.nixlore.dev>
In-Reply-To: <503456.patch.09daa4363918@nixpkgs.nixlore.dev>
References: <503456@nixpkgs.nixlore.dev> <503456.patch.09daa4363918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503456#discussion_r3003644904
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steamvr-linux-fixes/package.nix b/pkgs/by-name/st/steamvr-linux-fixes/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  pname = "steamvr-linux-fixes";
> +  version = "v0.1.3";
> +  src = fetchFromGitHub {
> +    owner = "BnuuySolutions";
> +    repo = "SteamVRLinuxFixes";
> +    tag = "v0.1.3";

By convention the version of the package needs to start with a number (see [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning) ), also this is a way to not repeat the version 2 times

```suggestion
let
  version = "0.1.3";
in
stdenv.mkDerivation {
  pname = "steamvr-linux-fixes";
  inherit version;
  src = fetchFromGitHub {
    owner = "BnuuySolutions";
    repo = "SteamVRLinuxFixes";
    tag = "v${version}";
```
