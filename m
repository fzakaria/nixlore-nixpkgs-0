From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reevr: add build options, add mrtnvgr to maintainers
Date: Tue, 11 Nov 2025 20:05:48 +0000
Message-ID: <460283.rc2515586630@nixpkgs.nixlore.dev>
In-Reply-To: <460283.patch.7a72af18f6ef@nixpkgs.nixlore.dev>
References: <460283@nixpkgs.nixlore.dev> <460283.patch.7a72af18f6ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460283#discussion_r2515586630
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reevr/package.nix b/pkgs/by-name/re/reevr/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "COPY_PLUGIN_AFTER_BUILD TRUE" "COPY_PLUGIN_AFTER_BUILD FALSE"
> +  '';
> +
> +  cmakeFlags = [
> +    "-DCMAKE_AR=${lib.getExe' stdenv.cc.cc "gcc-ar"}"
> +    "-DCMAKE_RANLIB=${lib.getExe' stdenv.cc.cc "gcc-ranlib"}"

```suggestion
    (lib.cmakeFeature "CMAKE_AR" (lib.getExe' stdenv.cc.cc "gcc-ar"))
    (lib.cmakeFeature "CMAKE_RANLIB" (lib.getExe' stdenv.cc.cc "gcc-ranlib"))
```
