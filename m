From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Build Failures with CMake 4
Date: Wed, 08 Oct 2025 05:43:39 +0000
Message-ID: <445447.c3379658679@nixpkgs.nixlore.dev>
In-Reply-To: <445447@nixpkgs.nixlore.dev>
References: <445447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3379658679
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reminder for everyone (especially @SchweGELBin who opened a lot of these): Patches are preferable over the cmake flag, because patches will start failing once upstream merges and releases cmake fixes. This ensures patches won't stay in nixpkgs forever. Contrary, passing a `-DCMAKE_POLICY_VERSION_MINIMUM` flag will only hard-fail once something else breaks in unforeseen ways and will be hard to debug and likely forgotten. Please please please prefer patches, unless there is very good reason not to. I can be convinced to accept `substituteInPlace --replace-fail`, but cmake flag is probably never the best option.
