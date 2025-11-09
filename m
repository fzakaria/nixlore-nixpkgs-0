From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] time12: add build options, add mrtnvgr to maintainers
Date: Sun, 09 Nov 2025 20:23:31 +0000
Message-ID: <460099.rc2508305564@nixpkgs.nixlore.dev>
In-Reply-To: <460099.patch.5ea43efac722@nixpkgs.nixlore.dev>
References: <460099@nixpkgs.nixlore.dev> <460099.patch.5ea43efac722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460099#discussion_r2508305564
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/time12/package.nix b/pkgs/by-name/ti/time12/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "COPY_PLUGIN_AFTER_BUILD TRUE" "COPY_PLUGIN_AFTER_BUILD FALSE"
> +  '';
> +
> +  cmakeFlags = [
> +    "-DCMAKE_AR=${stdenv.cc.cc}/bin/gcc-ar"
> +    "-DCMAKE_RANLIB=${stdenv.cc.cc}/bin/gcc-ranlib"

```suggestion
    "-DCMAKE_AR=${lib.getExe' stdenv.cc.cc "gcc-ar"}"
    "-DCMAKE_RANLIB=${lib.getExe' stdenv.cc.cc "gcc-ranlib"}"
```
