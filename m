From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libsecret (march)
Date: Wed, 15 Oct 2025 04:51:03 +0000
Message-ID: <452157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452157
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

Rebuilding system with march (gcc native machine code)

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/yga66kpp68s6brwh45a9lf2haqzgz50v-libsecret-0.21.7.tar.xz
source root is libsecret-0.21.7
setting SOURCE_DATE_EPOCH to timestamp 1742336217 of file "libsecret-0.21.7/tool/test-secret-tool.sh"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
patching script interpreter paths in ./tool/test-secret-tool-tpm2.sh ./tool/test-secret-tool.sh
./tool/test-secret-tool-tpm2.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/dnwb5ia05hiil9mnkg0ffqvyhmm7d0ml-bash-5.2p37/bin/sh"
./tool/test-secret-tool.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/dnwb5ia05hiil9mnkg0ffqvyhmm7d0ml-bash-5.2p37/bin/sh"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/xxzhkhvqdf0chkgri117whm62z9y8nyh-libsecret-0.21.7 --libdir=/nix/store/xxzhkhvqdf0chkgri117whm62z9y8nyh-libsecret-0.21.7/lib --libexecdir=/nix/store/xxzhkhvqdf0chkgri117whm62z9y8nyh-libsecret-0.21.7/libexec --bindir=/nix/store/xxzhkhvqdf0chkgri117whm62z9y8nyh-libsecret-0.21.7/bin --sbindir=/nix/store/xxzhkhvqdf0chkgri117whm62z9y8nyh-libsecret-0.21.7/sbin --includedir=/nix/store/p1nv53h17075cbgj0dz68pqi4b1qmf6y-libsecret-0.21.7-dev/include --mandir=/nix/store/xxzhkhvqdf0chkgri117whm62z9y8nyh-libsecret-0.21.7/share/man --infodir=/nix/store/xxzhkhvqdf0chkgri117whm62z9y8nyh-libsecret-0.21.7/share/info --localedir=/nix/store/xxzhkhvqdf0chkgri117whm62z9y8nyh-libsecret-0.21.7/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain -Dintrospection=true -Dgtk_doc=true -Dtpm2=false -Dbashcompdir=share/bash-completion/completions
The Meson build system
Version: 1.7.2
Source dir: /build/libsecret-0.21.7
Build dir: /build/libsecret-0.21.7/build
Build type: native build
Project name: libsecret
Project version: 0.21.7
C compiler for the host machine: gcc (gcc 14.3.0 "gcc (GCC) 14.3.0")
C linker for the host machine: gcc ld.bfd 2.44
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/gyj3fmy4vn4gvk61x38mdac35r8214m2-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency glib-2.0 found: YES 2.84.3
Run-time dependency gio-2.0 found: YES 2.84.3
Run-time dependency gio-unix-2.0 found: YES 2.84.3
Run-time dependency libgcrypt found: YES 1.10.3
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency tss2-esys found: NO (tried pkgconfig and cmake)
Run-time dependency tss2-mu found: NO (tried pkgconfig and cmake)
Run-time dependency tss2-rc found: NO (tried pkgconfig and cmake)
Run-time dependency tss2-tctildr found: NO (tried pkgconfig and cmake)
Library m found: YES
Checking for function "mlock" : YES 
Configuring config.h using configuration
Program dbus-run-session found: YES (/nix/store/4ifmks673rj2h2afydvmwyq2062gcrwi-dbus-1.14.10/bin/dbus-run-session)
Program msgfmt found: YES (/nix/store/njn1y4mj2v5m4ppgn87mxq7l9ylj6x2x-gettext-0.22.5/bin/msgfmt)
Program msginit found: YES (/nix/store/njn1y4mj2v5m4ppgn87mxq7l9ylj6x2x-gettext-0.22.5/bin/msginit)
Program msgmerge found: YES (/nix/store/njn1y4mj2v5m4ppgn87mxq7l9ylj6x2x-gettext-0.22.5/bin/msgmerge)
Program xgettext found: YES (/nix/store/njn1y4mj2v5m4ppgn87mxq7l9ylj6x2x-gettext-0.22.5/bin/xgettext)
Configuring secret-version.h using configuration
Dependency gio-2.0 found: YES 2.84.3 (cached)
Program /nix/store/x2d1x0hrxzn8kgax9v9m045fzs36c2cb-glib-2.84.3-dev/bin/gdbus-codegen found: YES (/nix/store/x2d1x0hrxzn8kgax9v9m045fzs36c2cb-glib-2.84.3-dev/bin/gdbus-codegen)
Dependency glib-2.0 found: YES 2.84.3 (cached)
Program /nix/store/x2d1x0hrxzn8kgax9v9m045fzs36c2cb-glib-2.84.3-dev/bin/glib-mkenums found: YES (/nix/store/x2d1x0hrxzn8kgax9v9m045fzs36c2cb-glib-2.84.3-dev/bin/glib-mkenums)
Dependency glib-2.0 found: YES 2.84.3 (cached)
Program /nix/store/x2d1x0hrxzn8kgax9v9m045fzs36c2cb-glib-2.84.3-dev/bin/glib-mkenums found: YES (/nix/store/x2d1x0hrxzn8kgax9v9m045fzs36c2cb-glib-2.84.3-dev/bin/glib-mkenums)
Run-time dependency gobject-introspection-1.0 found: YES 1.84.0
Dependency gobject-introspection-1.0 found: YES 1.84.0 (cached)
Program /nix/store/l7c80wxxxiw04l7h66v5j90wsihdwxbq-gobject-introspection-1.84.0-dev/bin/g-ir-scanner found: YES (/nix/store/l7c80wxxxiw04l7h66v5j90wsihdwxbq-gobject-introspection-1.84.0-dev/bin/g-ir-scanner)
Dependency gobject-introspection-1.0 found: YES 1.84.0 (cached)
Program /nix/store/l7c80wxxxiw04l7h66v5j90wsihdwxbq-gobject-introspection-1.84.0-dev/bin/g-ir-compiler found: YES (/nix/store/l7c80wxxxiw04l7h66v5j90wsihdwxbq-gobject-introspection-1.84.0-dev/bin/g-ir-compiler)
Program vapigen found: YES (/nix/store/qv3g2bhz3zln8yxnnzd8a6znpxidd2q6-vala-0.56.18/bin/vapigen)
Program vapigen found: YES (/nix/store/qv3g2bhz3zln8yxnnzd8a6znpxidd2q6-vala-0.56.18/bin/vapigen)
Program python3 found: YES (/nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/bin/python3.12)
Program gjs found: YES (/nix/store/ggj0ds1q7wz9s7rrh1w67id2q36abd4l-gjs-1.84.2/bin/gjs)
Vala compiler for the host machine: valac (valac 0.56.18)
Library glib-2.0 found: YES
Library gio-2.0 found: YES
Library glib-2.0 found: YES
Library gio-2.0 found: YES
Program test-secret-tool.sh found: YES (/build/libsecret-0.21.7/tool/test-secret-tool.sh)
Program xsltproc found: YES (/nix/store/7skrcd8qv74n5m6xcnm8ivc1gcdks9hs-libxslt-1.1.43-bin/bin/xsltproc)
Configuring libsecret.toml using configuration
Build-time dependency gi-docgen found: YES 2025.3
Program gi-docgen found: YES (/nix/store/dp1k7yyzsamhdvxv3skazrzg1hj7cgd1-gi-docgen-2025.3/bin/gi-docgen)
Build targets in project: 98
NOTICE: Future-deprecated features used:
 * 0.56.0: {'meson.build_root', 'meson.source_root'}

libsecret 0.21.7

  User defined options
    auto_features: enabled
    bashcompdir  : share/bash-completion/completions
    bindir       : /nix/store/xxzhkhvqdf0chkgri117whm62z9y8nyh-libsecret-0.21.7/bin
    buildtype    : plain
    gtk_doc      : true
    includedir   : /nix/store/p1nv53h17075cbgj0dz68pqi4b1qmf6y-libsecret-0.21.7-dev/include
    infodir      : /nix/store/xxzhkhvqdf0chkgri117whm62z9y8nyh-libsecret-0.21.7/share/info
    introspection: true
    libdir       : /nix/store/xxzhkhvqdf0chkgri117whm62z9y8nyh-libsecret-0.21.7/lib
    libexecdir   : /nix/store/xxzhkhvqdf0chkgri117whm62z9y8nyh-libsecret-0.21.7/libexec
    localedir    : /nix/store/xxzhkhvqdf0chkgri117whm62z9y8nyh-libsecret-0.21.7/share/locale
    mandir       : /nix/store/xxzhkhvqdf0chkgri117whm62z9y8nyh-libsecret-0.21.7/share/man
    prefix       : /nix/store/xxzhkhvqdf0chkgri117whm62z9y8nyh-libsecret-0.21.7
    sbindir      : /nix/store/xxzhkhvqdf0chkgri117whm62z9y8nyh-libsecret-0.21.7/sbin
    tpm2         : false
    wrap_mode    : nodownload

Found ninja-1.12.1 at /nix/store/m9fc8ns00af3r7w2ma9011w5yz9xm64z-ninja-1.12.1/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j16
[1/149] Compiling C object egg/libegg.a.p/egg-fips-libgcrypt.c.o
[2/149] Generating GObject enum file libsecret/secret-enum-types.h (wrapped by meson to capture output)
[3/149] Generating gdbus source libsecret/secret-dbus-generated.c
[4/149] Compiling C object egg/libegg.a.p/egg-unix-credentials.c.o
[5/149] Generating gdbus header libsecret/secret-dbus-generated.h
[6/149] Compiling C object egg/libegg.a.p/egg-dh.c.o
[7/149] Compiling C object egg/test-secmem.p/test-secmem.c.o
[8/149] Compiling C object egg/test-hex.p/test-hex.c.o
[9/149] Compiling C object libsecret/libmock-service.so.p/mock-service.c.o
[10/149] Compiling C object egg/libegg.a.p/egg-buffer.c.o
[11/149] Compiling C object egg/libegg.a.p/egg-libgcrypt.c.o
[12/149] Compiling C object egg/test-dh.p/test-dh.c.o
[13/149] Compiling C object egg/libegg.a.p/egg-hex.c.o
[14/149] Generating GObject enum file libsecret/secret-enum-types.c (wrapped by meson to capture output)
[15/149] Compiling C object egg/libegg.a.p/egg-keyring1-libgcrypt.c.o
[16/149] Compiling C object egg/libegg.a.p/egg-hkdf-libgcrypt.c.o
[17/149] Compiling C object egg/test-hkdf.p/test-hkdf.c.o
[18/149] Compiling C object libsecret/libsecret-1.so.0.0.0.p/secret-attributes.c.o
[19/149] Compiling C object egg/libegg.a.p/egg-dh-libgcrypt.c.o
[20/149] Compiling C object egg/libegg.a.p/egg-testing.c.o
[21/149] Compiling C object libsecret/libsecret-1.so.0.0.0.p/secret-schemas.c.o
[22/149] Compiling C object libsecret/libsecret-1.so.0.0.0.p/secret-backend.c.o
[23/149] Compiling C object libsecret/libsecret-1.so.0.0.0.p/secret-retrievable.c.o
[24/149] Compiling C object libsecret/libsecret-1.so.0.0.0.p/secret-schema.c.o
[25/149] Compiling C object libsecret/libsecret-1.so.0.0.0.p/meson-generated_.._secret-enum-types.c.o
[26/149] Compiling C object libsecret/libsecret-1.so.0.0.0.p/secret-value.c.o
[27/149] Compiling C object libsecret/libsecret-1.so.0.0.0.p/secret-prompt.c.o
[28/149] Compiling C object libsecret/libsecret-1.so.0.0.0.p/secret-util.c.o
[29/149] Compiling C object libsecret/libsecret-1.so.0.0.0.p/secret-session.c.o
[30/149] Linking target libsecret/libmock-service.so
[31/149] Compiling C object libsecret/libsecret-1.so.0.0.0.p/secret-file-item.c.o
[32/149] Compiling C object egg/libegg.a.p/egg-secure-memory.c.o
[33/149] Linking static target egg/libegg.a
[34/149] Generating symbol file libsecret/libmock-service.so.p/libmock-service.so.symbols
[35/149] Compiling C object libsecret/test-prompt.p/test-prompt.c.o
[36/149] Compiling C object libsecret/test-attributes.p/test-attributes.c.o
[37/149] Compiling C object libsecret/libsecret-1.so.0.0.0.p/secret-password.c.o
[38/149] Compiling C object libsecret/libsecret-1.so.0.0.0.p/secret-service.c.o
[39/149] Compiling C object libsecret/test-service.p/test-service.c.o
[40/149] Compiling C object libsecret/test-value.p/test-value.c.o
[41/149] Compiling C object libsecret/libsecret-1.so.0.0.0.p/secret-file-collection.c.o
[42/149] Building translation po/ab/LC_MESSAGES/libsecret-ab.mo
[43/149] Compiling C object libsecret/libsecret-1.so.0.0.0.p/secret-collection.c.o
[44/149] Building translation po/an/LC_MESSAGES/libsecret-an.mo
[45/149] Compiling C object libsecret/libsecret-1.so.0.0.0.p/secret-file-backend.c.o
[46/149] Building translation po/as/LC_MESSAGES/libsecret-as.mo
[47/149] Building translation po/ar/LC_MESSAGES/libsecret-ar.mo
[48/149] Building translation po/be/LC_MESSAGES/libsecret-be.mo
[49/149] Compiling C object libsecret/test-session.p/test-session.c.o
[50/149] Building translation po/bs/LC_MESSAGES/libsecret-bs.mo
[51/149] Building translation po/bg/LC_MESSAGES/libsecret-bg.mo
[52/149] Building translation po/ckb/LC_MESSAGES/libsecret-ckb.mo
[53/149] Building translation po/ca/LC_MESSAGES/libsecret-ca.mo
[54/149] Building translation po/ca@valencia/LC_MESSAGES/libsecret-ca@valencia.mo
[55/149] Building translation po/cs/LC_MESSAGES/libsecret-cs.mo
[56/149] Building translation po/da/LC_MESSAGES/libsecret-da.mo
[57/149] Building translation po/eo/LC_MESSAGES/libsecret-eo.mo
[58/149] Building translation po/de/LC_MESSAGES/libsecret-de.mo
[59/149] Building translation po/el/LC_MESSAGES/libsecret-el.mo
[60/149] Building translation po/en_GB/LC_MESSAGES/libsecret-en_GB.mo
[61/149] Building translation po/es/LC_MESSAGES/libsecret-es.mo
[62/149] Building translation po/eu/LC_MESSAGES/libsecret-eu.mo
[63/149] Building translation po/fa/LC_MESSAGES/libsecret-fa.mo
[64/149] Building translation po/fi/LC_MESSAGES/libsecret-fi.mo
[65/149] Building translation po/fr/LC_MESSAGES/libsecret-fr.mo
[66/149] Building translation po/fur/LC_MESSAGES/libsecret-fur.mo
[67/149] Building translation po/gl/LC_MESSAGES/libsecret-gl.mo
[68/149] Building translation po/he/LC_MESSAGES/libsecret-he.mo
[69/149] Building translation po/hi/LC_MESSAGES/libsecret-hi.mo
[70/149] Building translation po/hr/LC_MESSAGES/libsecret-hr.mo
[71/149] Building translation po/ie/LC_MESSAGES/libsecret-ie.mo
[72/149] Building translation po/id/LC_MESSAGES/libsecret-id.mo
[73/149] Building translation po/hu/LC_MESSAGES/libsecret-hu.mo
[74/149] Building translation po/it/LC_MESSAGES/libsecret-it.mo
[75/149] Building translation po/ka/LC_MESSAGES/libsecret-ka.mo
[76/149] Building translation po/ja/LC_MESSAGES/libsecret-ja.mo
[77/149] Building translation po/kk/LC_MESSAGES/libsecret-kk.mo
[78/149] Building translation po/kab/LC_MESSAGES/libsecret-kab.mo
[79/149] Building translation po/ko/LC_MESSAGES/libsecret-ko.mo
[80/149] Building translation po/lt/LC_MESSAGES/libsecret-lt.mo
[81/149] Building translation po/ml/LC_MESSAGES/libsecret-ml.mo
[82/149] Building translation po/ms/LC_MESSAGES/libsecret-ms.mo
[83/149] Building translation po/lv/LC_MESSAGES/libsecret-lv.mo
[84/149] Building translation po/ne/LC_MESSAGES/libsecret-ne.mo
[85/149] Building translation po/nb/LC_MESSAGES/libsecret-nb.mo
[86/149] Building translation po/nl/LC_MESSAGES/libsecret-nl.mo
[87/149] Building translation po/oc/LC_MESSAGES/libsecret-oc.mo
[88/149] Building translation po/pa/LC_MESSAGES/libsecret-pa.mo
[89/149] Building translation po/pl/LC_MESSAGES/libsecret-pl.mo
[90/149] Building translation po/pt/LC_MESSAGES/libsecret-pt.mo
[91/149] Building translation po/ro/LC_MESSAGES/libsecret-ro.mo
[92/149] Building translation po/ru/LC_MESSAGES/libsecret-ru.mo
[93/149] Building translation po/pt_BR/LC_MESSAGES/libsecret-pt_BR.mo
[94/149] Building translation po/sk/LC_MESSAGES/libsecret-sk.mo
[95/149] Building translation po/sl/LC_MESSAGES/libsecret-sl.mo
[96/149] Building translation po/sr/LC_MESSAGES/libsecret-sr.mo
[97/149] Building translation po/sr@latin/LC_MESSAGES/libsecret-sr@latin.mo
[98/149] Building translation po/ta/LC_MESSAGES/libsecret-ta.mo
[99/149] Building translation po/sv/LC_MESSAGES/libsecret-sv.mo
[100/149] Building translation po/tg/LC_MESSAGES/libsecret-tg.mo
[101/149] Building translation po/uk/LC_MESSAGES/libsecret-uk.mo
[102/149] Building translation po/vi/LC_MESSAGES/libsecret-vi.mo
[103/149] Building translation po/tr/LC_MESSAGES/libsecret-tr.mo
[104/149] Building translation po/zh_CN/LC_MESSAGES/libsecret-zh_CN.mo
[105/149] Building translation po/zh_HK/LC_MESSAGES/libsecret-zh_HK.mo
[106/149] Building translation po/zh_TW/LC_MESSAGES/libsecret-zh_TW.mo
[107/149] Compiling C object libsecret/test-password.p/test-password.c.o
[108/149] Linking target egg/test-hkdf
[109/149] Compiling C object libsecret/libsecret-1.so.0.0.0.p/secret-item.c.o
[110/149] Compiling C object libsecret/libsecret-1.so.0.0.0.p/secret-methods.c.o
[111/149] Linking target egg/test-hex
[112/149] Linking target egg/test-dh
[113/149] Linking target egg/test-secmem
[114/149] Compiling C object libsecret/test-item.p/test-item.c.o
[115/149] Generating docs/man/secret-tool.1 with a custom command
[116/149] Compiling C object tool/secret-tool.p/secret-tool.c.o
../tool/secret-tool.c: In function 'write_password_stdout':
../tool/secret-tool.c:202:17: warning: ignoring return value of 'write' declared with attribute 'warn_unused_result' [-Wunused-result]
  202 |                 write (1, "\n", 1);
      |                 ^~~~~~~~~~~~~~~~~~
[117/149] Compiling C object libsecret/test-file-collection.p/test-file-collection.c.o
[118/149] Compiling C object libsecret/libsecret-1.so.0.0.0.p/secret-paths.c.o
[119/149] Compiling C object libsecret/test-paths.p/test-paths.c.o
[120/149] Compiling C object libsecret/test-methods.p/test-methods.c.o
[121/149] Compiling C object libsecret/test-collection.p/test-collection.c.o
[122/149] Generating libsecret/MockService-0.gir with a custom command (wrapped by meson to set env)
[123/149] Generating libsecret/MockService-0.typelib with a custom command
[124/149] Compiling C object libsecret/libsecret-1.so.0.0.0.p/meson-generated_.._secret-dbus-generated.c.o
[125/149] Linking target libsecret/libsecret-1.so.0.0.0
[126/149] Generating symbol file libsecret/libsecret-1.so.0.0.0.p/libsecret-1.so.0.0.0.symbols
[127/149] Linking target libsecret/test-attributes
[128/149] Linking target tool/secret-tool
[129/149] Linking target libsecret/test-prompt
[130/149] Linking target libsecret/test-session
[131/149] Linking target libsecret/test-value
[132/149] Linking target libsecret/test-file-collection
[133/149] Linking target libsecret/test-item
[134/149] Linking target libsecret/test-paths
[135/149] Linking target libsecret/test-service
[136/149] Linking target libsecret/test-password
[137/149] Linking target libsecret/test-collection
[138/149] Linking target libsecret/test-methods
[139/149] Generating libsecret/Secret-1.gir with a custom command (wrapped by meson to set env)
[140/149] Generating libsecret/Secret-1.typelib with a custom command
[141/149] Generating libsecret/libsecret-1.vapi with a custom command
[142/149] Generating libsecret/mock-service-0.vapi with a custom command
[143/149] Compiling Vala source libsecret/libsecret-1.vapi libsecret/mock-service-0.vapi ../libsecret/test-vala-unstable.vala
[144/149] Compiling Vala source libsecret/libsecret-1.vapi libsecret/mock-service-0.vapi ../libsecret/test-vala-lang.vala
[145/149] Compiling C object libsecret/test-vala-unstable.p/meson-generated_test-vala-unstable.c.o
[146/149] Linking target libsecret/test-vala-unstable
[147/149] Compiling C object libsecret/test-vala-lang.p/meson-generated_test-vala-lang.c.o
[148/149] Linking target libsecret/test-vala-lang
[149/149] Generating docs/reference/libsecret/libsecret-doc with a custom command
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ninja: Entering directory `/build/libsecret-0.21.7/build'
ninja: no work to do.
 1/24 libsecret:libegg / test-hex                         OK              0.27s
 2/24 libsecret:libegg / test-dh                          OK              0.24s
 3/24 libsecret:libegg / test-hkdf                        OK              0.24s
 4/24 libsecret:libsecret / test-attributes               OK              0.23s
 5/24 libsecret:libsecret / test-value                    OK              0.21s
 6/24 libsecret:libegg / test-secmem                      OK              0.63s
 7/24 libsecret:javascript / test-js-lookup               OK              0.46s
 8/24 libsecret:libsecret / test-file-collection          OK              0.66s
 9/24 libsecret:javascript / test-js-clear                OK              0.76s
10/24 libsecret:javascript / test-js-store                OK              0.78s
11/24 libsecret:vala / test-vala-lang                     OK              0.51s
12/24 libsecret:vala / test-vala-unstable                 OK              0.46s
13/24 libsecret:python / test-py-store                    OK              1.34s
14/24 libsecret:secret-tool / test-secret-tool.sh         OK              0.75s
15/24 libsecret:python / test-py-lookup                   OK              1.80s
16/24 libsecret:libsecret / test-session                  OK              1.95s
17/24 libsecret:python / test-py-clear                    OK              1.97s
18/24 libsecret:libsecret / test-prompt                   OK              3.73s
19/24 libsecret:libsecret / test-password                 OK              4.46s
20/24 libsecret:libsecret / test-collection               FAIL            4.81s   (exit status 133 or signal 5 SIGTRAP)
>>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MESON_TEST_ITERATION=1 MALLOC_PERTURB_=157 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 LD_LIBRARY_PATH=/build/libsecret-0.21.7/build/libsecret UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /nix/store/4ifmks673rj2h2afydvmwyq2062gcrwi-dbus-1.14.10/bin/dbus-run-session --config-file=/nix/store/4ifmks673rj2h2afydvmwyq2062gcrwi-dbus-1.14.10/share/dbus-1/session.conf /build/libsecret-0.21.7/build/libsecret/test-collection
 ✀  
TAP version 14
# random seed: R02S626c483b35c01829586ee8149b6385b4
1..27
# Start of collection tests
# GLib-DEBUG: unsetenv() is not thread-safe and should not be used after threads are created
ok 1 /collection/new-sync
# GLib-DEBUG: setenv()/putenv() are not thread-safe and should not be used after threads are created
# GLib-GIO-DEBUG: GTask secret_collection_async_initable_init_async (source object: 0x460660, source tag: 0x7ffff7f77370) finalized without ever returning (using g_task_return_*()). This potentially indicates a bug in the program.
# GLib-DEBUG: unsetenv() is not thread-safe and should not be used after threads are created
ok 2 /collection/new-async
# GLib-DEBUG: setenv()/putenv() are not thread-safe and should not be used after threads are created
# GLib-DEBUG: unsetenv() is not thread-safe and should not be used after threads are created
ok 3 /collection/new-sync-noexist
# GLib-DEBUG: setenv()/putenv() are not thread-safe and should not be used after threads are created
# GLib-GIO-DEBUG: GTask secret_collection_async_initable_init_async (source object: 0x45bc60, source tag: 0x7ffff7f77370) finalized without ever returning (using g_task_return_*()). This potentially indicates a bug in the program.
# GLib-DEBUG: unsetenv() is not thread-safe and should not be used after threads are created
ok 4 /collection/new-async-noexist
# GLib-DEBUG: setenv()/putenv() are not thread-safe and should not be used after threads are created
# GLib-DEBUG: unsetenv() is not thread-safe and should not be used after threads are created
ok 5 /collection/for-alias-sync
# GLib-DEBUG: setenv()/putenv() are not thread-safe and should not be used after threads are created
# GLib-GIO-DEBUG: GTask secret_collection_async_initable_init_async (source object: 0x4620c0, source tag: 0x7ffff7f77370) finalized without ever returning (using g_task_return_*()). This potentially indicates a bug in the program.
# GLib-DEBUG: unsetenv() is not thread-safe and should not be used after threads are created
ok 6 /collection/for-alias-async
# GLib-DEBUG: setenv()/putenv() are not thread-safe and should not be used after threads are created
# GLib-DEBUG: unsetenv() is not thread-safe and should not be used after threads are created
ok 7 /collection/for-alias-load-sync
# GLib-DEBUG: setenv()/putenv() are not thread-safe and should not be used after threads are created
# GLib-GIO-DEBUG: GTask secret_collection_async_initable_init_async (source object: 0x466160, source tag: 0x7ffff7f77370) finalized without ever returning (using g_task_return_*()). This potentially indicates a bug in the program.
# GLib-GIO-DEBUG: GTask secret_item_async_initable_init_async (source object: 0x45dd10, source tag: 0x7ffff7f7b460) finalized without ever returning (using g_task_return_*()). This potentially indicates a bug in the program.
# GLib-GIO-DEBUG: GTask secret_item_async_initable_init_async (source object: 0x467ba0, source tag: 0x7ffff7f7b460) finalized without ever returning (using g_task_return_*()). This potentially indicates a bug in the program.
# GLib-GIO-DEBUG: GTask secret_item_async_initable_init_async (source object: 0x468d30, source tag: 0x7ffff7f7b460) finalized without ever returning (using g_task_return_*()). This potentially indicates a bug in the program.
# GLib-DEBUG: unsetenv() is not thread-safe and should not be used after threads are created
ok 8 /collection/for-alias-load-async
# GLib-DEBUG: setenv()/putenv() are not thread-safe and should not be used after threads are created
# GLib-DEBUG: unsetenv() is not thread-safe and should not be used after threads are created
ok 9 /collection/create-sync
# GLib-DEBUG: setenv()/putenv() are not thread-safe and should not be used after threads are created
# GLib-GIO-DEBUG: GTask secret_collection_async_initable_init_async (source object: 0x46bf70, source tag: 0x7ffff7f77370) finalized without ever returning (using g_task_return_*()). This potentially indicates a bug in the program.
# GLib-DEBUG: unsetenv() is not thread-safe and should not be used after threads are created
ok 10 /collection/create-async
# GLib-DEBUG: setenv()/putenv() are not thread-safe and should not be used after threads are created
# GLib-DEBUG: unsetenv() is not thread-safe and should not be used after threads are created
ok 11 /collection/properties
# GLib-DEBUG: setenv()/putenv() are not thread-safe and should not be used after threads are created
# GLib-DEBUG: unsetenv() is not thread-safe and should not be used after threads are created
ok 12 /collection/items
# GLib-DEBUG: setenv()/putenv() are not thread-safe and should not be used after threads are created
# GLib-DEBUG: unsetenv() is not thread-safe and should not be used after threads are created
ok 13 /collection/items-empty
# GLib-DEBUG: setenv()/putenv() are not thread-safe and should not be used after threads are created
# GLib-GIO-DEBUG: GTask secret_collection_async_initable_init_async (source object: 0x462d80, source tag: 0x7ffff7f77370) finalized without ever returning (using g_task_return_*()). This potentially indicates a bug in the program.
# GLib-DEBUG: unsetenv() is not thread-safe and should not be used after threads are created
ok 14 /collection/items-empty-async
# GLib-DEBUG: setenv()/putenv() are not thread-safe and should not be used after threads are created
# GLib-DEBUG: unsetenv() is not thread-safe and should not be used after threads are created
ok 15 /collection/set-label-sync
# GLib-DEBUG: setenv()/putenv() are not thread-safe and should not be used after threads are created
# GLib-DEBUG: unsetenv() is not thread-safe and should not be used after threads are created
ok 16 /collection/set-label-async
# GLib-DEBUG: setenv()/putenv() are not thread-safe and should not be used after threads are created
# GLib-GIO-DEBUG: GTask secret_collection_async_initable_init_async (source object: 0x464120, source tag: 0x7ffff7f77370) finalized without ever returning (using g_task_return_*()). This potentially indicates a bug in the program.
# GLib-DEBUG: unsetenv() is not thread-safe and should not be used after threads are created
ok 17 /collection/set-label-prop
# GLib-DEBUG: setenv()/putenv() are not thread-safe and should not be used after threads are created
# libsecret-INFO: Remote error from secret service: org.freedesktop.DBus.Error.NoReply: Message recipient disconnected from message bus without replying
not ok /collection/delete-sync - libsecret-FATAL-WARNING: couldn't set SecretCollection Label: Message recipient disconnected from message bus without replying
Bail out!


21/24 libsecret:libsecret / test-item                     OK              5.01s
22/24 libsecret:libsecret / test-paths                    OK              5.62s
23/24 libsecret:libsecret / test-methods                  OK              6.60s
24/24 libsecret:libsecret / test-service                  OK             16.12s

Summary of Failures:

20/24 libsecret:libsecret / test-collection       FAIL            4.81s   (exit status 133 or signal 5 SIGTRAP)

Ok:                 23  
Expected Fail:      0   
Fail:               1   
Unexpected Pass:    0   
Skipped:            0   
Timeout:            0   

Full log written to /build/libsecret-0.21.7/build/meson-logs/testlog.txt
```

### Additional context

I will run `--keep-failed` with the rebuild again and update with the test log

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.05 (Warbler), 25.05.20250815.ad7196a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/fbnlawcsvls3033n9ddi81grgw030881-source`
```

### Notify maintainers

@lovek323 @7c6f434c @bobby285271 @hedning @jtojnar @dasj19 @bobby285271 @hedning @jtojnar @dasj19

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/452157
