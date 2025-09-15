From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsigsegv: disable stackoverflow tests on x86_64-darwin
Date: Mon, 15 Sep 2025 19:31:09 +0000
Message-ID: <442969.rc2349913185@nixpkgs.nixlore.dev>
In-Reply-To: <442969.patch.192caeb4d0b3@nixpkgs.nixlore.dev>
References: <442969@nixpkgs.nixlore.dev> <442969.patch.192caeb4d0b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442969#discussion_r2349913185
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsigsegv/package.nix b/pkgs/by-name/li/libsigsegv/package.nix
> @@ -16,6 +16,14 @@ stdenv.mkDerivation rec {
>  
>    patches = if enableSigbusFix then [ ./sigbus_fix.patch ] else null;
>  
> +  # stackoverflow tests fail on Rosetta, preventing Hydra from building x86_64-darwin binaries
> +  preConfigure = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
> +    if [[ $(uname -m) != x86_64 ]] ; then

```suggestion
    if [[ "$(sysctl -n sysctl.proc_translated 2> /dev/null || echo '0')" == "1" ]]; then
```
