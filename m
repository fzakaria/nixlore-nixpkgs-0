From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aribb24: make use of autoreconfHook
Date: Mon, 15 Sep 2025 22:34:18 +0000
Message-ID: <443184.r3226520539@nixpkgs.nixlore.dev>
In-Reply-To: <443184@nixpkgs.nixlore.dev>
References: <443184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443184#pullrequestreview-3226520539
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
$ diffoscope ./result-old/ ./result-new/
--- ./result-old/
+++ ./result-new/
│   --- ./result-old/lib
├── +++ ./result-new/lib
│ │   --- ./result-old/lib/libaribb24.la
│ ├── +++ ./result-new/lib/libaribb24.la
│ │ @@ -34,8 +34,8 @@
│ │  shouldnotlink=no
│ │  
│ │  # Files to dlopen/dlpreopen
│ │  dlopen=''
│ │  dlpreopen=''
│ │  
│ │  # Directory that this library needs to be installed in:
│ │ +libdir='/nix/store/gk96kjk6wygy6z1i4hp0n07s6m0vz9ak-aribb24-1.0.4/lib'
│ │ -libdir='/nix/store/ppc4ij64nppvdzp5339sgk8m0f5qgn7p-aribb24-1.0.4/lib'
│ │   --- ./result-old/lib/pkgconfig
│ ├── +++ ./result-new/lib/pkgconfig
│ │ │   --- ./result-old/lib/pkgconfig/aribb24.pc
│ │ ├── +++ ./result-new/lib/pkgconfig/aribb24.pc
│ │ │ @@ -1,8 +1,8 @@
│ │ │ -prefix=/nix/store/ppc4ij64nppvdzp5339sgk8m0f5qgn7p-aribb24-1.0.4
│ │ │ +prefix=/nix/store/gk96kjk6wygy6z1i4hp0n07s6m0vz9ak-aribb24-1.0.4
│ │ │  exec_prefix=${prefix}
│ │ │  includedir=${prefix}/include
│ │ │  datarootdir=${prefix}/share
│ │ │  libdir=${exec_prefix}/lib
│ │ │  datadir=${datarootdir}
│ │ │  pkgincludedir=${prefix}/include/aribb24
│ │ │  pkgdatadir=${datadir}/aribb24
```

Identical modulo self-references.

Reviewed-by: SandaruKasa <SandaruKasa@users.noreply.github.com>
