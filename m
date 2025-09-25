From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.islpy: use isl_0_27; remove unused imath
Date: Thu, 25 Sep 2025 12:38:34 +0000
Message-ID: <445932.c3333737565@nixpkgs.nixlore.dev>
In-Reply-To: <445932@nixpkgs.nixlore.dev>
References: <445932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445932#issuecomment-3333737565
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem was resolved in recent staging by
```
scikitBuildFlagsHook() {
  concatTo flagsArray cmakeFlags cmakeFlagsArray

  for arg in "${flagsArray[@]}"; do
    appendToVar pypaBuildFlags "-Ccmake.args=$arg"
  done
}

preConfigureHooks+=(scikitBuildFlagsHook)
```
