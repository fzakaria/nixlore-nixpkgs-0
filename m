From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mop: 1.0.0 -> 0-unstable-2025-12-20
Date: Sun, 28 Dec 2025 14:47:03 +0000
Message-ID: <472797.rc2649743942@nixpkgs.nixlore.dev>
In-Reply-To: <472797.rc2649568294@nixpkgs.nixlore.dev>
References: <472797@nixpkgs.nixlore.dev> <472797.rc2649568294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472797#discussion_r2649743942
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mop/package.nix b/pkgs/by-name/mo/mop/package.nix
> @@ -4,25 +4,25 @@
> [...]
> -    for i in *.go **/*.go; do
> -        substituteInPlace $i --replace michaeldv/termbox-go nsf/termbox-go
> -    done
> -    substituteInPlace Makefile --replace mop/cmd mop/mop
> -    mv cmd mop
> +  postPatch = ''
> +    # unsafe.Slice requires go1.17 or later
> +    substituteInPlace go.mod --replace-fail 'go 1.15' 'go 1.17'

It was! I had a build error: `# unsafe.Slice requires go1.17 or later`. I'm not able to reproduce the success you're getting here. I'm not sure what could be different. Here is some log output that might help:
```
✦2 ❯ nix-build --expr 'with import /home/jrestivo/dev/nixpkgs {config.allowUnfree = true;}; mop.goModules' --substituters ""
/nix/store/hqzs5hdr8x6kam76n8nfk2axdngfz60a-mop-0-unstable-2025-12-20-go-modules
jrestivo in 🌐 desktop in ~/d/nixpkgs on  jr/mp [$!?] via 🐍 v3.13.0a6 on ☁️  (us-east-1)
✦2 ❯ nix-build --expr 'with import /home/jrestivo/dev/nixpkgs {config.allowUnfree = true;}; mop.src' --substituters ""
/nix/store/gyfc139y6lrq0s5jp22y9lld2nr32k6a-source
jrestivo in 🌐 desktop in ~/d/nixpkgs on  jr/mp [$!?] via 🐍 v3.13.0a6 on ☁️  (us-east-1)
✦2 ❯ sudo nix-store --delete --ignore-liveness /nix/store/gyfc139y6lrq0s5jp22y9lld2nr32k6a-source /nix/store/hqzs5hdr8x6kam76n8nfk2axdngfz60a-mop-0-unstable-2025-12-20-go-modules
✦2 ❮ nix-build --expr 'with import /home/jrestivo/dev/nixpkgs {config.allowUnfree = true;}; mop' --substituters ""
these 3 derivations will be built:
  /nix/store/z0pifx3m1wryg5yqk91qzr7j1x7y8ixm-source.drv
  /nix/store/3nfk1627jmfsgv56g78kax1wpm8vjsxi-mop-0-unstable-2025-12-20-go-modules.drv
  /nix/store/bzqd0xlj4jpv6vnkpc1w1n58g6lpx91c-mop-0-unstable-2025-12-20.drv
building '/nix/store/z0pifx3m1wryg5yqk91qzr7j1x7y8ixm-source.drv'...
structuredAttrs is enabled

trying https://github.com/mop-tracker/mop/archive/64f37500a195d9c4e01eb3a97199b00515e9fd7a.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
100 27564   0 27564   0     0 31247     0  --:--:-- --:--:-- --:--:-- 45940
unpacking source archive /build/download.tar.gz
building '/nix/store/3nfk1627jmfsgv56g78kax1wpm8vjsxi-mop-0-unstable-2025-12-20-go-modules.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/gyfc139y6lrq0s5jp22y9lld2nr32k6a-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
go: downloading github.com/nsf/termbox-go v1.1.1
go: downloading github.com/eiannone/keyboard v0.0.0-20200508000154-caf4b762e807
go: downloading github.com/Knetic/govaluate v3.0.0+incompatible
go: downloading golang.org/x/sys v0.1.0
go: downloading github.com/mattn/go-runewidth v0.0.13
go: downloading github.com/rivo/uniseg v0.2.0
Running phase: installPhase
building '/nix/store/bzqd0xlj4jpv6vnkpc1w1n58g6lpx91c-mop-0-unstable-2025-12-20.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/gyfc139y6lrq0s5jp22y9lld2nr32k6a-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Building subPackage .
Building subPackage ./cmd/mop
# golang.org/x/sys/unix
vendor/golang.org/x/sys/unix/syscall.go:83:16: unsafe.Slice requires go1.17 or later (-lang was set to go1.16; check go.mod)
vendor/golang.org/x/sys/unix/syscall_linux.go:2255:9: unsafe.Slice requires go1.17 or later (-lang was set to go1.16; check go.mod)
vendor/golang.org/x/sys/unix/syscall_unix.go:118:7: unsafe.Slice requires go1.17 or later (-lang was set to go1.16; check go.mod)
vendor/golang.org/x/sys/unix/sysvshm_unix.go:33:7: unsafe.Slice requires go1.17 or later (-lang was set to go1.16; check go.mod)
error: Cannot build '/nix/store/bzqd0xlj4jpv6vnkpc1w1n58g6lpx91c-mop-0-unstable-2025-12-20.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/p25ndnrbci1grap4iwkhh4m8263jra6v-mop-0-unstable-2025-12-20
       Last 14 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/gyfc139y6lrq0s5jp22y9lld2nr32k6a-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Building subPackage .
       > Building subPackage ./cmd/mop
       > # golang.org/x/sys/unix
       > vendor/golang.org/x/sys/unix/syscall.go:83:16: unsafe.Slice requires go1.17 or later (-lang was set to go1.16; check go.mod)
       > vendor/golang.org/x/sys/unix/syscall_linux.go:2255:9: unsafe.Slice requires go1.17 or later (-lang was set to go1.16; check go.mod)
       > vendor/golang.org/x/sys/unix/syscall_unix.go:118:7: unsafe.Slice requires go1.17 or later (-lang was set to go1.16; check go.mod)
       > vendor/golang.org/x/sys/unix/sysvshm_unix.go:33:7: unsafe.Slice requires go1.17 or later (-lang was set to go1.16; check go.mod)
       For full logs, run:
         nix log /nix/store/bzqd0xlj4jpv6vnkpc1w1n58g6lpx91c-mop-0-unstable-2025-12-20.drv
jrestivo in 🌐 desktop in ~/d/nixpkgs on  jr/mp [$!?] via 🐍 v3.13.0a6 on ☁️  (us-east-1) took 9s
✦2 ❯ git diff
diff --git a/pkgs/by-name/mo/mop/package.nix b/pkgs/by-name/mo/mop/package.nix
index b755479797d8..745c5248cc30 100644
--- a/pkgs/by-name/mo/mop/package.nix
+++ b/pkgs/by-name/mo/mop/package.nix
@@ -15,11 +15,9 @@ buildGoModule {
     hash = "sha256-j6+bzWfYTBMjgJbyd6JQno2eFTUGHYAv8c4x1Ocp878=";
   };

-  vendorHash = "sha256-Jq6SMnCUvuccEP85x1EEYnafUEeBT+AmqeikFvesMYY=";
+  vendorHash = "sha256-la+OBaOekmGT+Qq+tDnTu5lrtyiEuKTwTv+rCo+phwM=";

   postPatch = ''
-    # unsafe.Slice requires go1.17 or later
-    substituteInPlace go.mod --replace-fail 'go 1.15' 'go 1.17'
     # go says: github.com/rivo/uniseg@v0.2.0: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
     # so need to explicitly require it
     echo 'require github.com/rivo/uniseg v0.2.0' >> go.mod
✦ ❯ git log
commit b4c8350fb327f76ded8e84970119d79acdc2fdbc (HEAD -> jr/mp, o2/jr/mp)
Author: Justin Restivo <justin@restivo.me>
Date:   Sat Dec 20 14:47:26 2025 -0500

    mop: 1.0.0 -> 0-unstable-2025-12-20
```
