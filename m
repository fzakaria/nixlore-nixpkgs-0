From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garage: use system-libs instead of bundled-libs
Date: Wed, 07 Oct 2026 12:41:45 +0000
Message-ID: <571119.c6038127814@nixpkgs.nixlore.dev>
In-Reply-To: <571119@nixpkgs.nixlore.dev>
References: <571119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571119#issuecomment-6038127814
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### garage_1:

```
[nix-shell:~/git/NixOS/nixpkgs]$ nix-diff /nix/store/s3amjy44n0q8048r1y48zlm0g0scaa8d-garage-1.3.1 /nix/store/60kb4jbdj5c59alpfyzpshr2ny56xxwl-garage-1.3.1
- /nix/store/s3amjy44n0q8048r1y48zlm0g0scaa8d-garage-1.3.1:{out}
+ /nix/store/60kb4jbdj5c59alpfyzpshr2ny56xxwl-garage-1.3.1:{out}
• The set of input derivation names do not match:
    + libsodium-1.0.22-unstable-2026-08-13
• The input derivation named `garage-1.3.1-vendor` differs
  - /nix/store/fciwh5i19x5vn3qwkmzw2r8nvwzi0l4v-garage-1.3.1-vendor.drv:{out}
  + /nix/store/bq3q4xwcpp0j0p1n0a2sj9xxm8galfqf-garage-1.3.1-vendor.drv:{out}
  • The input derivation named `garage-1.3.1-vendor-staging` differs
    - /nix/store/acskna3rr660y1scbggd4zg5iy02wjbq-garage-1.3.1-vendor-staging.drv:{out}
    + /nix/store/kh64qg38ksa03agcdxqy9hsxzlq1paqy-garage-1.3.1-vendor-staging.drv:{out}
    • The input derivation named `source` differs
      - /nix/store/14px3w98qrf6w4wkczyj2sa9v588j8bp-source.drv:{out}
      + /nix/store/a76f4vjidv2qx36ggz2nkh0gjii5inxl-source.drv:{out}
      • The environments do not match:
          __json=''
          {"SSL_CERT_FILE":"/no-cert-file.crt","buildInputs":[],"builder":"/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/bash","cmakeFlags":[],"configureFlags":[],"curlOpts":"","curlOptsList":[],"depsBuildBuild":[],"depsBuildBuildPropagated":[],"depsBuildTarget":[],"depsBuildTargetPropagated":[],"depsHostHost":[],"depsHostHostPropagated":[],"depsTargetTarget":[],"depsTargetTargetPropagated":[],"doCheck":false,"doInstallCheck":false,"downloadToTemp":true,"env":{"SSL_CERT_FILE":"/no-cert-file.crt"},"executable":false,"extension":"tar.gz","githubBase":"git.deuxfleurs.fr","hash":"sha256-wkCnJmbulnhzwHvzdpzh9MRceOzmPdhOogffwhqNGPg=","impureEnvVars":["http_proxy","https_proxy","ftp_proxy","all_proxy","no_proxy","HTTP_PROXY","HTTPS_PROXY","FTP_PROXY","ALL_PROXY","NO_PROXY","NIX_SSL_CERT_FILE","NIX_CURL_FLAGS","NIX_HASHED_MIRRORS","NIX_CONNECT_TIMEOUT","NIX_MIRRORS_alsa","NIX_MIRRORS_apache","NIX_MIRRORS_bioc","NIX_MIRRORS_bitlbee","NIX_MIRRORS_centos","NIX_MIRRORS_cpan","NIX_MIRRORS_cran","NIX_MIRRORS_debian","NIX_MIRRORS_dub","NIX_MIRRORS_fedora","NIX_MIRRORS_gcc","NIX_MIRRORS_gentoo","NIX_MIRRORS_gnome","NIX_MIRRORS_gnu","NIX_MIRRORS_gnupg","NIX_MIRRORS_hackage","NIX_MIRRORS_hashedMirrors","NIX_MIRRORS_ibiblioPubLinux","NIX_MIRRORS_imagemagick","NIX_MIRRORS_kde","NIX_MIRRORS_kernel","NIX_MIRRORS_luarocks","NIX_MIRRORS_maven","NIX_MIRRORS_mozilla","NIX_MIRRORS_mysql","NIX_MIRRORS_openbsd","NIX_MIRRORS_opensuse","NIX_MIRRORS_osdn","NIX_MIRRORS_postgresql","NIX_MIRRORS_pypi","NIX_MIRRORS_qt","NIX_MIRRORS_sageupstream","NIX_MIRRORS_samba","NIX_MIRRORS_savannah","NIX_MIRRORS_sourceforge","NIX_MIRRORS_steamrt","NIX_MIRRORS_tcsh","NIX_MIRRORS_testpypi","NIX_MIRRORS_texhistoric","NIX_MIRRORS_ubuntu","NIX_MIRRORS_xfce","NIX_MIRRORS_xorg"],"mesonFlags":[],"mirrorsListFile":"/nix/store/808pz59rm1qby6rnhg8jkgiwqjc1bl7a-mirrors-list","name":"source","nativeBuildInputs":["/nix/store/y3sbnb3z49c7xaq66cj5z5wss2v000wq-curl-8.22.0-dev"],"nixpkgsVersion":"26.11","outputChecks":{"out":{}},"outputHash":"sha256-wkCnJmbulnhzwHvzdpzh9MRceOzmPdhOogffwhqNGPg=","outputHashMode":"recursive","outputs":["out"],"owner":"Deuxfleurs","patches":[],"postFetch":"unpackDir=\"$TMPDIR/unpack\"\nmkdir \"$unpackDir\"\ncd \"$unpackDir\"\n\nrenamed=\"$TMPDIR/download.tar.gz\"\nmv \"$downloadedFile\" \"$renamed\"\nunpackFile \"$renamed\"\nchmod -R +w \"$unpackDir\"\nif [ $(ls -A \"$unpackDir\" | wc -l) != 1 ]; then\n  echo \"error: zip file must contain a single file or directory.\"\n  echo \"hint: Pass stripRoot=false; to fetchzip to assume flat list of files.\"\n  exit 1\nfi\nfn=$(cd \"$unpackDir\" && ls -A)\nif [ -f \"$unpackDir/$fn\" ]; then\n  mkdir $out\nfi\nmv \"$unpackDir/$fn\" \"$out\"\n\n\nchmod 755 \"$out\"\n","preferHashedMirrors":false,"preferLocalBuild":true,"propagatedBuildInputs":[],"propagatedNativeBuildInputs":[],"recursiveHash":true,"repo":"garage","rev":"v1.3.1","revCustom":"v1.3.1","showURLs":false,"stdenv":"/nix/store/xai718x2gpf0kf73zwhhv50likh5c18l-stdenv-linux-no-cc","strictDeps":true,"stripRoot":true,"system":"x86_64-linux","urls":["https://git.deuxfleurs.fr/Deuxfleurs/garage/archive/v1.3.1.tar.gz"]}\"$out\"\n","preferHashedMirrors":false,"preferLocalBuild":true,"propagatedBuildInputs":[],"propagatedNativeBuildInputs":[],"recursiveHash":true,"repo":"garage","rev":"refs/tags/v1.3.1","showURLs":false,"stdenv":"/nix/store/xai718x2gpf0kf73zwhhv50likh5c18l-stdenv-linux-no-cc","strictDeps":true,"stripRoot":true,"system":"x86_64-linux","tag":"v1.3.1","urls":["https://git.deuxfleurs.fr/Deuxfleurs/garage/archive/refs/tags/v1.3.1.tar.gz"]}
      ''
    • Skipping environment comparison
  • Skipping environment comparison
• Input derivations differ but have already been compared
    source
• Skipping environment comparison

[nix-shell:~/git/NixOS/nixpkgs]$ ldd /nix/store/s3amjy44n0q8048r1y48zlm0g0scaa8d-garage-1.3.1/bin/garage | grep sodium

[nix-shell:~/git/NixOS/nixpkgs]$ ldd /nix/store/60kb4jbdj5c59alpfyzpshr2ny56xxwl-garage-1.3.1/bin/garage | grep sodium
	libsodium.so.26 => /nix/store/jn3b4qd96ni82spqlsdvrxfw201p8d7a-libsodium-1.0.22-unstable-2026-08-13/lib/libsodium.so.26 (0x00007654eff04000)
```
### garage_2:

```
[nix-shell:~/git/NixOS/nixpkgs]$ nix-diff /nix/store/3cxr3b8sg7790j82cwm4dxm48b3gjznw-garage-2.4.1 /nix/store/8h8rqnhij50l2wkcqapf3f34vplg8px1-garage-2.4.1
- /nix/store/3cxr3b8sg7790j82cwm4dxm48b3gjznw-garage-2.4.1:{out}
+ /nix/store/8h8rqnhij50l2wkcqapf3f34vplg8px1-garage-2.4.1:{out}
• The set of input derivation names do not match:
    + libsodium-1.0.22-unstable-2026-08-13
• The input derivation named `garage-2.4.1-vendor` differs
  - /nix/store/1xdif11jabp6gyrks8wij7kaqlgx8dwf-garage-2.4.1-vendor.drv:{out}
  + /nix/store/dxk128rfs8kbfmvzaj1b4bm4yayy2447-garage-2.4.1-vendor.drv:{out}
  • The input derivation named `garage-2.4.1-vendor-staging` differs
    - /nix/store/svmrh129jz9iwv5zq0hhv5zkx0x1rhci-garage-2.4.1-vendor-staging.drv:{out}
    + /nix/store/xcm113i6f1v4c6zkgr48n9nw903xamyf-garage-2.4.1-vendor-staging.drv:{out}
    • The input derivation named `source` differs
      - /nix/store/111crm85dbx8rql1mhq0mxm48vkrh6p5-source.drv:{out}
      + /nix/store/3s30xa3zvpsbk2r19wn96py2lg1pixkx-source.drv:{out}
      • The environments do not match:
          __json=''
          {"SSL_CERT_FILE":"/no-cert-file.crt","buildInputs":[],"builder":"/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/bash","cmakeFlags":[],"configureFlags":[],"curlOpts":"","curlOptsList":[],"depsBuildBuild":[],"depsBuildBuildPropagated":[],"depsBuildTarget":[],"depsBuildTargetPropagated":[],"depsHostHost":[],"depsHostHostPropagated":[],"depsTargetTarget":[],"depsTargetTargetPropagated":[],"doCheck":false,"doInstallCheck":false,"downloadToTemp":true,"env":{"SSL_CERT_FILE":"/no-cert-file.crt"},"executable":false,"extension":"tar.gz","githubBase":"git.deuxfleurs.fr","hash":"sha256-+3w4R0IGxc7GCVW3t7Izt6Y5PVUjxHsdLrr74ckR9Mg=","impureEnvVars":["http_proxy","https_proxy","ftp_proxy","all_proxy","no_proxy","HTTP_PROXY","HTTPS_PROXY","FTP_PROXY","ALL_PROXY","NO_PROXY","NIX_SSL_CERT_FILE","NIX_CURL_FLAGS","NIX_HASHED_MIRRORS","NIX_CONNECT_TIMEOUT","NIX_MIRRORS_alsa","NIX_MIRRORS_apache","NIX_MIRRORS_bioc","NIX_MIRRORS_bitlbee","NIX_MIRRORS_centos","NIX_MIRRORS_cpan","NIX_MIRRORS_cran","NIX_MIRRORS_debian","NIX_MIRRORS_dub","NIX_MIRRORS_fedora","NIX_MIRRORS_gcc","NIX_MIRRORS_gentoo","NIX_MIRRORS_gnome","NIX_MIRRORS_gnu","NIX_MIRRORS_gnupg","NIX_MIRRORS_hackage","NIX_MIRRORS_hashedMirrors","NIX_MIRRORS_ibiblioPubLinux","NIX_MIRRORS_imagemagick","NIX_MIRRORS_kde","NIX_MIRRORS_kernel","NIX_MIRRORS_luarocks","NIX_MIRRORS_maven","NIX_MIRRORS_mozilla","NIX_MIRRORS_mysql","NIX_MIRRORS_openbsd","NIX_MIRRORS_opensuse","NIX_MIRRORS_osdn","NIX_MIRRORS_postgresql","NIX_MIRRORS_pypi","NIX_MIRRORS_qt","NIX_MIRRORS_sageupstream","NIX_MIRRORS_samba","NIX_MIRRORS_savannah","NIX_MIRRORS_sourceforge","NIX_MIRRORS_steamrt","NIX_MIRRORS_tcsh","NIX_MIRRORS_testpypi","NIX_MIRRORS_texhistoric","NIX_MIRRORS_ubuntu","NIX_MIRRORS_xfce","NIX_MIRRORS_xorg"],"mesonFlags":[],"mirrorsListFile":"/nix/store/808pz59rm1qby6rnhg8jkgiwqjc1bl7a-mirrors-list","name":"source","nativeBuildInputs":["/nix/store/y3sbnb3z49c7xaq66cj5z5wss2v000wq-curl-8.22.0-dev"],"nixpkgsVersion":"26.11","outputChecks":{"out":{}},"outputHash":"sha256-+3w4R0IGxc7GCVW3t7Izt6Y5PVUjxHsdLrr74ckR9Mg=","outputHashMode":"recursive","outputs":["out"],"owner":"Deuxfleurs","patches":[],"postFetch":"unpackDir=\"$TMPDIR/unpack\"\nmkdir \"$unpackDir\"\ncd \"$unpackDir\"\n\nrenamed=\"$TMPDIR/download.tar.gz\"\nmv \"$downloadedFile\" \"$renamed\"\nunpackFile \"$renamed\"\nchmod -R +w \"$unpackDir\"\nif [ $(ls -A \"$unpackDir\" | wc -l) != 1 ]; then\n  echo \"error: zip file must contain a single file or directory.\"\n  echo \"hint: Pass stripRoot=false; to fetchzip to assume flat list of files.\"\n  exit 1\nfi\nfn=$(cd \"$unpackDir\" && ls -A)\nif [ -f \"$unpackDir/$fn\" ]; then\n  mkdir $out\nfi\nmv \"$unpackDir/$fn\" \"$out\"\n\n\nchmod 755 \"$out\"\n","preferHashedMirrors":false,"preferLocalBuild":true,"propagatedBuildInputs":[],"propagatedNativeBuildInputs":[],"recursiveHash":true,"repo":"garage","rev":"v2.4.1","revCustom":"v2.4.1","showURLs":false,"stdenv":"/nix/store/xai718x2gpf0kf73zwhhv50likh5c18l-stdenv-linux-no-cc","strictDeps":true,"stripRoot":true,"system":"x86_64-linux","urls":["https://git.deuxfleurs.fr/Deuxfleurs/garage/archive/v2.4.1.tar.gz"]}\"$out\"\n","preferHashedMirrors":false,"preferLocalBuild":true,"propagatedBuildInputs":[],"propagatedNativeBuildInputs":[],"recursiveHash":true,"repo":"garage","rev":"refs/tags/v2.4.1","showURLs":false,"stdenv":"/nix/store/xai718x2gpf0kf73zwhhv50likh5c18l-stdenv-linux-no-cc","strictDeps":true,"stripRoot":true,"system":"x86_64-linux","tag":"v2.4.1","urls":["https://git.deuxfleurs.fr/Deuxfleurs/garage/archive/refs/tags/v2.4.1.tar.gz"]}
      ''
    • Skipping environment comparison
  • Skipping environment comparison
• Input derivations differ but have already been compared
    source
• Skipping environment comparison

[nix-shell:~/git/NixOS/nixpkgs]$ ldd /nix/store/8h8rqnhij50l2wkcqapf3f34vplg8px1-garage-2.4.1/bin/garage | grep sodium
	libsodium.so.26 => /nix/store/jn3b4qd96ni82spqlsdvrxfw201p8d7a-libsodium-1.0.22-unstable-2026-08-13/lib/libsodium.so.26 (0x000073e2ae8be000)

[nix-shell:~/git/NixOS/nixpkgs]$ ldd /nix/store/3cxr3b8sg7790j82cwm4dxm48b3gjznw-garage-2.4.1/bin/garage | grep sodium

[nix-shell:~/git/NixOS/nixpkgs]$ 
```
