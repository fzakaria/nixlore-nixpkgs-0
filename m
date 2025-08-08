From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Fri, 08 Aug 2025 22:17:25 +0000
Message-ID: <431820.c3169434005@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3169434005
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mesonbuild/meson/blob/14c2300ddefcb5d92f099bd8661ee8edd33cc73a/mesonbuild/environment.py#L974-L988

```python
    def get_shared_lib_dir(self) -> str:
        "Install dir for the shared library"
        m = self.machines.host
        # Windows has no RPATH or similar, so DLLs must be next to EXEs.
        if m.is_windows() or m.is_cygwin():
            return self.get_bindir()
        return self.get_libdir()

    def get_static_lib_dir(self) -> str:
        "Install dir for the static library"
        return self.get_libdir()
```

This Meson code is a good example. They have already had the presence of mine to make separate `get_shared_lib_dir` and  `get_static_lib_dir` functions. All we need to do is make there be some way to override those definitions.

Also note, that if we want to on all platforms have the static library dir be `${!outputDev}/lib`, we will probably want half that yak-shave anyways. (unless we think we can get away with just doing `--libdir=${!outputDev/lib}`). 

I would want https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/me/meson/setup-hook.sh to get this patch:

```diff
diff --git a/pkgs/by-name/me/meson/setup-hook.sh b/pkgs/by-name/me/meson/setup-hook.sh
index 7d9fd6de0e6d..1f0e67fb1eea 100644
--- a/pkgs/by-name/me/meson/setup-hook.sh
+++ b/pkgs/by-name/me/meson/setup-hook.sh
@@ -14,6 +14,8 @@ mesonConfigurePhase() {
     # See multiple-outputs.sh and meson’s coredata.py
     flagsArray+=(
         "--libdir=${!outputLib}/lib"
+        "--staticlibdir=${!outputDev}/lib"
+        "--sharedlibdir=${!outputLib}/lib"
         "--libexecdir=${!outputLib}/libexec"
         "--bindir=${!outputBin}/bin"
         "--sbindir=${!outputBin}/sbin"
```

And then I would make Meson take those two new args to define the two functions above, and make the current logic the fallback, so passing `--sharedlibdir` would override the use of `self.get_bindir()` on Windows.
