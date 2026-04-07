From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retroshare: fix build with gcc 14 and newer cmake
Date: Tue, 07 Apr 2026 17:53:53 +0000
Message-ID: <507625.rc3046901025@nixpkgs.nixlore.dev>
In-Reply-To: <507625.patch.b8866890e5b9@nixpkgs.nixlore.dev>
References: <507625@nixpkgs.nixlore.dev> <507625.patch.b8866890e5b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507625#discussion_r3046901025
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/retroshare/default.nix b/pkgs/applications/networking/p2p/retroshare/default.nix
> @@ -88,6 +88,24 @@ stdenv.mkDerivation rec {
> [...]
> +      --replace-fail "unsigned char bool[1]=" 'unsigned char bool_val[1]=' \
> +      --replace-fail "limited_read(bool," "limited_read(bool_val," \
> +      --replace-fail "limited_read (bool," "limited_read (bool_val," \
> +      --replace-fail "!!bool[0]" "!!bool_val[0]"
> +
> +    # Update cmake version for supportlibs to fix build with newer cmake
> +    substituteInPlace supportlibs/udp-discovery-cpp/CMakeLists.txt \
> +      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.5)"

```suggestion
      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
```
