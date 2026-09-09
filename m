From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Wed, 09 Sep 2026 01:37:41 +0000
Message-ID: <557896.c5594443138@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#issuecomment-5594443138
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(On linux)

```
>  nix-shell --pure -I nixpkgs=. \
    -p swiftPackages.swift swiftPackages.swiftpm \
    --run '
      cd "$(mktemp -d)"
      swift package init --type executable
      swift build --build-system swiftbuild
    '
Creating executable package: tmp.iSREC0lUeW
Creating Package.swift
Creating .gitignore
Creating Sources
Creating Sources/tmp.iSREC0lUeW/tmp_iSREC0lUeW.swift
/tmp/nix-shell-2756581-2465848208/rc: line 6: 2756712 Segmentation fault         (core dumped) swift build --build-system swiftbuild
```

```
>  nix-shell --pure -I nixpkgs=. \
    -p swiftPackages.swift swiftPackages.swiftpm \
    --run '
      cd "$(mktemp -d)"
      swift package init --type executable
      swift build
    '
Creating executable package: tmp.bXpxxK8zva
Creating Package.swift
Creating .gitignore
Creating Sources
Creating Sources/tmp.bXpxxK8zva/tmp_bXpxxK8zva.swift
Building for debugging...
[8/8] Linking tmp.bXpxxK8zva
Build complete! (1.46s)
```

On darwin it passes, though there are some warnings that look suspicious, including for your reference:

```
>  nix-shell --pure -I nixpkgs=. \
    -p swiftPackages.swift swiftPackages.swiftpm \
    --run '
      cd "$(mktemp -d)"
      swift package init --type executable
      swift build --build-system swiftbuild
    '
Creating executable package: tmp.9ZZ0ZmRIIK
Creating Package.swift
Creating .gitignore
Creating Sources
Creating Sources/tmp.9ZZ0ZmRIIK/tmp_9ZZ0ZmRIIK.swift
warning: 'tmp.9zz0zmriik': Warning: supplying the --target arm64-apple-macosx14.0 != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
Building for debugging...
warning: MACOSX_DEPLOYMENT_TARGET The macOS deployment target 'MACOSX_DEPLOYMENT_TARGET' is set to 26.0.0, but the range of supported deployment target versions is 10.13 to 14.4.99.
warning: MACOSX_DEPLOYMENT_TARGET The macOS deployment target 'MACOSX_DEPLOYMENT_TARGET' is set to 26.0.0, but the range of supported deployment target versions is 10.13 to 14.4.99.
warning: /private/tmp/nix-shell-77391-2656798834/tmp.9ZZ0ZmRIIK/.build/arm64-apple-macosx/Intermediates.noindex/tmp.9ZZ0ZmRIIK.build/Debug/tmp.9ZZ0ZmRIIK.build/Objects-normal/arm64/tmp.9ZZ0ZmRIIK-primary-emit-module.dia Could not read serialized diagnostics file: unable to find libclang
warning: /private/tmp/nix-shell-77391-2656798834/tmp.9ZZ0ZmRIIK/.build/arm64-apple-macosx/Intermediates.noindex/tmp.9ZZ0ZmRIIK.build/Debug/tmp.9ZZ0ZmRIIK--335B92234B46ED60-testable.build/Objects-normal/arm64/tmp.9ZZ0ZmRIIK--335B92234B46ED60-testable-primary-emit-module.dia Could not read serialized diagnostics file: unable to find libclang
warning: /private/tmp/nix-shell-77391-2656798834/tmp.9ZZ0ZmRIIK/.build/arm64-apple-macosx/Intermediates.noindex/tmp.9ZZ0ZmRIIK.build/Debug/tmp.9ZZ0ZmRIIK--335B92234B46ED60-testable.build/Objects-normal/arm64/tmp_9ZZ0ZmRIIK.dia Could not read serialized diagnostics file: unable to find libclang
warning: /private/tmp/nix-shell-77391-2656798834/tmp.9ZZ0ZmRIIK/.build/arm64-apple-macosx/Intermediates.noindex/tmp.9ZZ0ZmRIIK.build/Debug/tmp.9ZZ0ZmRIIK.build/Objects-normal/arm64/tmp_9ZZ0ZmRIIK.dia Could not read serialized diagnostics file: unable to find libclang
warning: Overriding '-mmacos-version-min=14.0' option with '-target arm64-apple-macos26.0.0' [-Woverriding-option]
warning: Overriding '-mmacos-version-min=14.0' option with '-target arm64-apple-macos26.0.0' [-Woverriding-option]
warning: MACOSX_DEPLOYMENT_TARGET The macOS deployment target 'MACOSX_DEPLOYMENT_TARGET' is set to 26.0.0, but the range of supported deployment target versions is 10.13 to 14.4.99.

[100/100]
Build complete! (0.792597208 seconds)
```
