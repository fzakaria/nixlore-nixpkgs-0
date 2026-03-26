From: "funkeleinhorn" <funkeleinhorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: 9.0.8 -> 10.0.0
Date: Thu, 26 Mar 2026 14:30:17 +0000
Message-ID: <502580.c4135389403@nixpkgs.nixlore.dev>
In-Reply-To: <502580@nixpkgs.nixlore.dev>
References: <502580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502580#issuecomment-4135389403
X-GitHub-Login: funkeleinhorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I moved `libspnav` from the `nativeBuildInputs` in `base.nix` to a Linux only `buildInput` as it should be available at runtime and the feature using it is [only compiled for Linux](https://gitlab.com/kicad/code/kicad/-/blob/master/common/CMakeLists.txt?ref_type=heads#L320).

> * the wrapper still sets KICAD9 env vars

I updated the versioned env vars to match the new major version.

> * warnings about missing design block libs

Can not reproduce. Also there is AFAIK no upstream (default) design block lib that would need to be packaged: https://gitlab.com/kicad/libraries

Please re-review the updated PR and feel free to merge if everything is alright :)
