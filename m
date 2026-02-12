From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_transmission=5F4:_4.0.6_=E2=86=92_4.1.0?=
Date: Thu, 12 Feb 2026 15:01:57 +0000
Message-ID: <457906.rc2799394590@nixpkgs.nixlore.dev>
In-Reply-To: <457906.patch.d3f0b664a120@nixpkgs.nixlore.dev>
References: <457906@nixpkgs.nixlore.dev> <457906.patch.d3f0b664a120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457906#discussion_r2799394590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
> @@ -62,30 +65,16 @@ let
> [...]
> -        "Transmission.xcodeproj/project.pbxproj"
> -      ];
> -    })
> -  ];
> -
>    outputs = [
>      "out"
>      "apparmor"

Should we set:

```
    (cmakeFeature "RUN_CLANG_TIDY" "OFF")
    (cmakeFeature "USE_SYSTEM_DEFAULT" "ON")
    (cmakeFeature "USE_SYSTEM_GTEST" "ON")
    (cmakeFeature "WideInteger_DIR" "${wide-integer}/lib/cmake/wide-integer/")
```

from #485318 ?
