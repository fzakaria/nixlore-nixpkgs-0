From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dolphin-emu-primehack: 1.0.8 -> 1.0.9, fix darwin build
Date: Thu, 22 Oct 2026 17:52:14 +0000
Message-ID: <576892.rc4351680363@nixpkgs.nixlore.dev>
In-Reply-To: <576892.patch.9d114dde4705@nixpkgs.nixlore.dev>
References: <576892@nixpkgs.nixlore.dev> <576892.patch.9d114dde4705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576892#discussion_r4351680363
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
> @@ -52,158 +53,250 @@
> [...]
> +      substituteInPlace CMake/DolphinInjectVersionInfo.cmake \
> +        --replace-fail "/usr/libexec/PlistBuddy" "PlistBuddy"
> +    ''
> +    + lib.optionalString isPrimehack ''
> +      # the NSView type from AppKit is not being found
> +      substituteInPlace Source/Core/InputCommon/ControllerInterface/Quartz/QuartzKeyboardAndMouse.h --replace-fail \
> +        '#include <QuartzCore/QuartzCore.h>' \
> +        $'#include <QuartzCore/QuartzCore.h>\n#include <AppKit/AppKit.h>'

maybe 

```suggestion
      ${variantInfo.postPatch or ""}
```
