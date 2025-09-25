From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.islpy: use isl_0_27; remove unused imath
Date: Thu, 25 Sep 2025 12:06:49 +0000
Message-ID: <445932.c3333631690@nixpkgs.nixlore.dev>
In-Reply-To: <445932@nixpkgs.nixlore.dev>
References: <445932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445932#issuecomment-3333631690
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was some limitation using semicolon-seperated SKBUILD_CMAKE_ARGS. It will not support cmakeFlags containing ";" typically for cmake list string seperated with semicolon.
see https://github.com/scikit-build/scikit-build-core/issues/927

So i switched back to space-seperated CMAKE_ARGS, we should not worry about the space in cmakeFlags.
see https://github.com/scikit-build/scikit-build-core/pull/727. if we do need to pass some cmakeFlags containging space, we can use 
```
cmakeFlags = [
  "-DFeatureA='a b c'"
]; 
```
