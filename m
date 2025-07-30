From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] windows.sdk: init at 17.14.9+36310.24.-july.2025-
Date: Wed, 30 Jul 2025 19:41:52 +0000
Message-ID: <429005.c3137606391@nixpkgs.nixlore.dev>
In-Reply-To: <429005@nixpkgs.nixlore.dev>
References: <429005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429005#issuecomment-3137606391
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested as x86_64-darwin on a aarch64-darwin it ran into an issue.
```
mv: cannot move 'include' to a subdirectory of itself, 'Include/include'
error: builder for '/nix/store/nka2lligw2dzjzvpy4h2gdf52vcjvl1q-msvc-sdk-17.14.9+36310.24.-july.2025-.drv' failed with exit code 1;
       last 25 log lines:
       >   SDK.headers.x86_64.none [0s] █████████████████ 23.25 KiB/23.25 KiB 📦 splatted
       >   SDK.libs.x86_64 [0s] █████████████████████████ 66.40 MiB/66.40 MiB 📦 splatted
       >   SDK.libs.store.all [0s] ██████████████████████ 37.57 MiB/37.57 MiB 📦 splatted
       > ⠈ SDK.headers.all.store [0s] ██████████▆      165.65 MiB/244.07 MiB 📦 splatting
       >   SDK.headers.all.store [0s] █████████████████████ 5.22 MiB/5.22 MiB 📦 splatted
       >   SDK.headers.x86_64.none [0s] █████████████████ 23.25 KiB/23.25 KiB 📦 splatted
       >   SDK.libs.x86_64 [0s] █████████████████████████ 66.40 MiB/66.40 MiB 📦 splatted
       >   SDK.libs.store.all [0s] ██████████████████████ 37.57 MiB/37.57 MiB 📦 splatted
       > ⠒ SDK.headers.all.store [0s] ██████████████▄  221.61 MiB/244.07 MiB 📦 splatting
       >   SDK.headers.all.store [0s] █████████████████████ 5.22 MiB/5.22 MiB 📦 splatted
       >   SDK.headers.x86_64.none [0s] █████████████████ 23.25 KiB/23.25 KiB 📦 splatted
       >   SDK.libs.x86_64 [0s] █████████████████████████ 66.40 MiB/66.40 MiB 📦 splatted
       >   SDK.libs.store.all [0s] ██████████████████████ 37.57 MiB/37.57 MiB 📦 splatted
       >   SDK.headers.all.store [0s] █████████████████ 244.07 MiB/244.07 MiB 📦 splatted
       >   SDK.headers.all.store [0s] █████████████████████ 5.22 MiB/5.22 MiB 📦 splatted
       >   SDK.headers.x86_64.none [0s] █████████████████ 23.25 KiB/23.25 KiB 📦 splatted
       >   SDK.libs.x86_64 [0s] █████████████████████████ 66.40 MiB/66.40 MiB 📦 splatted
       >   SDK.libs.store.all [0s] ██████████████████████ 37.57 MiB/37.57 MiB 📦 splatted
       >   SDK.headers.all.store [0s] █████████████████████ 5.22 MiB/5.22 MiB 📦 splatted
       >   SDK.headers.x86_64.none [0s] █████████████████ 23.25 KiB/23.25 KiB 📦 splatted
       >   SDK.libs.x86_64 [0s] █████████████████████████ 66.40 MiB/66.40 MiB 📦 splatted
       >   SDK.libs.store.all [0s] ██████████████████████ 37.57 MiB/37.57 MiB 📦 splatted
       >   SDK.ucrt.all [0s] ██████████████████████████ 121.88 MiB/121.88 MiB 📦 splattedFixing directory names...
       > /nix/store/lrfsx3m2n5hbl53qpiifia07pa9fi5s7-msvc-sdk-17.14.9+36310.24.-july.2025-/Windows Kits/10 /private/tmp/nix-build-msvc-sdk-17.14.9+36310.24.-july.2025-.drv-0
       > mv: cannot move 'include' to a subdirectory of itself, 'Include/include'
       For full logs, run:
         nix log /nix/store/nka2lligw2dzjzvpy4h2gdf52vcjvl1q-msvc-sdk-17.14.9+36310.24.-july.2025-.drv
error: 1 dependencies of derivation '/nix/store/3kk4iq191nxz10qhhs587rld9kzrnl30-hello-msvc-salted-7gz784qdy1g9.drv' failed to build
```
