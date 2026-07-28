From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.*: Make libraries for jcef plugin available
Date: Tue, 28 Jul 2026 15:10:10 +0000
Message-ID: <546636.c5105947717@nixpkgs.nixlore.dev>
In-Reply-To: <546636@nixpkgs.nixlore.dev>
References: <546636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546636#issuecomment-5105947717
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!
This change doesn't just apply to Rider, it applies to all JetBrains IDEs. Please update the title and commit message accordingly.

The reason is that JetBrains now bundles a plugin called `jcef-plugin` that has the following binaries:

```
plugins/jcef-plugin/jcef/libGLESv2.so
plugins/jcef-plugin/jcef/libvk_swiftshader.so
plugins/jcef-plugin/jcef/libEGL.so
plugins/jcef-plugin/jcef/libcef.so
plugins/jcef-plugin/jcef/libjcef.so
plugins/jcef-plugin/jcef/libshared_mem_helper.so
```

before they used the binaries from their own patched JDK+JCEF:
```
readlink /nix/store/k4khfkfcx4h82xv1an78lj0spkpvslja-pycharm-2026.2/pycharm/jbr
/nix/store/9kbaijkrffswqmxzd4c08jk72npf7z6m-jetbrains-jdk-jcef-25.0.3-b508.4/lib/openjdk
```

```
jbr/lib/libcef.so
jbr/lib/libjcef.so
jbr/lib/libEGL.so
etc.
```

The change that introduced this: https://github.com/JetBrains/intellij-community/commit/e79a28c88a0a6f7c8cc34496d4bc1aa0373270a7
The YouTrack ticket is not public.

Is JCEF in the JDK then even needed anymore? Just adding all these dependencies when we have a working jdk+jcef seems very wasteful to me. I already added a few in the original update PR (#545759) but even then was confused on why we even need to.

In that case we should change it so the IDE uses `jdk-no-jcef` (see all-packages.nix). But only for the binary IDEs, not the source IDEs, those still need it. Alternatively we could maybe replace the jcef binaries in the plugin with the ones from nixpkgs? I really don't like that the IDEs bundle their own CEF now, that makes them more security critical to update.

@aoli-al do you know more by chance?
