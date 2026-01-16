From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Fri, 16 Jan 2026 02:48:37 +0000
Message-ID: <479368.c3757863392@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3757863392
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a way to check the `sha256sum` of the .zip file:
```nix
let
  # format: sri, hash-algo: sha256
  recursiveHash = "sha256-yobtPOLuN8fSgzA6ArOvKx+7bIPfXKnJ5jLj9gakI+k=";
  # format: base16, hash-algo: sha256
  flatHash = "21212dc4b7b11718df03cb1f55d6ee114cd4bb7a7436b45f28aed164a88eaea6";
in
fetchzip {
  stripRoot = false;
  url = "https://launcher.hytale.com/builds/release/linux/amd64/hytale-launcher-2026.01.15-12c5c6a.zip";
  hash = recursiveHash;
  postFetch = ''
    # note that fetchzip uses outputHashMode="recursive" whereas fetchurl uses outputHashMode="flat"
    # check that the hash code of the original zip file ($renamed) has the same hash as the `launcher.json`
    (set -euo pipefail; sha256sum -c <(echo "${flatHash}  $renamed"))
  '';
};
```
I am not sure what the best way to do this is; and maybe this should not be done during the build, but maybe during the update script is running.
Maybe there is also a way to do something with `nix-prefetch` to get both the recursive hash as well as the flat hash.
The variable `$renamed` is the original zip file, see https://github.com/karol-broda/nixpkgs/blob/65d4dd5e776f60c7d9f04232ea2d218c679e1363/pkgs/build-support/fetchzip/default.nix#L83-L85.
