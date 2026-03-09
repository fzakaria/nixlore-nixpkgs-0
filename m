From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages.migraphx: Code object builds failing
Date: Mon, 09 Mar 2026 23:34:44 +0000
Message-ID: <498371.c4027617070@nixpkgs.nixlore.dev>
In-Reply-To: <498371@nixpkgs.nixlore.dev>
References: <498371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498371#issuecomment-4027617070
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the issue, it's very similar to https://github.com/NixOS/nixpkgs/pull/493411 — hiprtc tries to dlopen `libamdhip64.so` by bare name and doesn't have its own dir in its rpath. I'll extend that fix, and add a regression impureTest.

As a short term workaround adding clr's lib folder to `LD_LIBRARY_PATH` should allow you to proceed. Something like `lib.makeLibraryPath [ rocmPackages.clr ]`.
