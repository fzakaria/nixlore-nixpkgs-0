From: "redxtech" <redxtech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadlock-mod-manager: 1.1.0 -> 2.3.0; deadlock-mod-manager-cef: init
Date: Thu, 12 Nov 2026 00:18:51 +0000
Message-ID: <576813.c6810526425@nixpkgs.nixlore.dev>
In-Reply-To: <576813@nixpkgs.nixlore.dev>
References: <576813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576813#issuecomment-6810526425
X-GitHub-Login: redxtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i am now also getting this error on launch, while using `amdgpu` on wayland.

i was able to fix the error locally by adding `libxkbcommon` & `libGL` to the function's args, and adding:
```
--prefix LD_LIBRARY_PATH : ${
  lib.makeLibraryPath [
    libxkbcommon
    libGL
  ]
}
```
to the `preFixup` wrapper args
