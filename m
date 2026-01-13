From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glslang: Enable tests
Date: Tue, 13 Jan 2026 16:33:05 +0000
Message-ID: <479398.c3745287964@nixpkgs.nixlore.dev>
In-Reply-To: <479398@nixpkgs.nixlore.dev>
References: <479398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479398#issuecomment-3745287964
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Making a note to check this out the next time my ppc64 machine is free

Squeezed this in just now. `gtest`-based test suite has two failures on big-endian.

1. UB in an error message, leading to different output:
   https://github.com/KhronosGroup/glslang/issues/2797
2. Something that looks like an endian-related issue with some strings, and some things not parsing correctly:
   https://github.com/KhronosGroup/glslang/issues/4145

So will skip that part of the tests on BE.
