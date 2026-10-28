From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson_201310w: keep the resource file name relative in the PPD
Date: Wed, 28 Oct 2026 21:11:18 +0000
Message-ID: <568735.c6480788131@nixpkgs.nixlore.dev>
In-Reply-To: <568735@nixpkgs.nixlore.dev>
References: <568735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568735#issuecomment-6480788131
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thx, done in 7f1ce11

One note on `stdenv.cc.cc.lib`
Alone it does not change the output, because only a hook sets the RUNPATH of a prebuilt library. I added `autoPatchelfHook` with it, and now `libEpson_201310w.so` finds `libstdc++` itself. Before, it loaded only because the C++ filter already had `libstdc++` in its process
