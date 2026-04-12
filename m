From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jetbrains.*-oss: 2025.3 -> 2026.1
Date: Sun, 12 Apr 2026 13:17:56 +0000
Message-ID: <506152.c4231583641@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152#issuecomment-4231583641
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found why installer doesn't install everything, it actually failed with things like
```
   java.lang.UnsatisfiedLinkError: ..../intellij-community/build/download/13et9hfdfu-jbrsdk-21.0.10-linux-x64-b1163.108.tar.gz.7dtp8yksyyy3.d/lib/libfontmanager.so: libfreetype.so.6: cannot open shared object file: No such file or directory
```
those are downloads made by installer and not coming through bazel, when packaged will need to be handled

As for `--nofetch` seems like a bazel bug, I've seen that adding it fails the build, but omitting succeeds (all without network)

For patching all the rules I've tried repoCache + vendorDir (without FOD and fetching, reusing repoCache and doing nix-patching), blanket patching + some custom patches in vendorDir may be a bit intrusive and potentially making produced package produce artifacts only working in nixos (if we change shell script templates to refer to nix paths, some chance final package will continue embedding them), so not yet sure how to best add this option, probably will prepare `bazel_8/build-support` with optional default and custom patching. A little more upstream-able approach would be to patch on `registry` level, but isn't simple for things like applying patchelf to bazel-rules-downloaded binaries. Also maybe will remove vendorDir FOD option, probably repoCache should cover all fetching, or at least same fetching that vendoring would do
