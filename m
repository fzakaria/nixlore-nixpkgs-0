From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.ktactilefeedback: put extra-cmake-modules in nativeBuildInputs
Date: Thu, 04 Jun 2026 22:27:16 +0000
Message-ID: <528128.c4626566335@nixpkgs.nixlore.dev>
In-Reply-To: <528128@nixpkgs.nixlore.dev>
References: <528128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528128#issuecomment-4626566335
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm… So I usually enable `strictDeps` in my packages, but I guess I forgot that for this one…

If you add `strictDeps` in addition to your proposed change here, then CMake is no longer able to find ECM:
```
ktactilefeedback> -- Could NOT find ECM (missing: ECM_DIR)
ktactilefeedback> -- 
ktactilefeedback>  * ECM (required version >= 5.11.0), Extra CMake Modules., <https://commits.kde.org/extra-cmake-modules>
ktactilefeedback> 
ktactilefeedback> CMake Error at /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/FeatureSummary.cmake:499 (message):
ktactilefeedback>   feature_summary() Error: REQUIRED package(s) are missing, aborting CMake
ktactilefeedback>   run.
ktactilefeedback> Call Stack (most recent call first):
ktactilefeedback>   CMakeLists.txt:11 (feature_summary)
```
Same thing happens with Lomiri's `cmake-extras`, which is why you'll always see that thrown into `buildInputs` over in `/pkgs/desktops/lomiri`.
