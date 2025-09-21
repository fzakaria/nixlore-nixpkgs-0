From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.arelle: 2.30.25 -> 2.37.59
Date: Sun, 21 Sep 2025 15:38:49 +0000
Message-ID: <444607.c3316073382@nixpkgs.nixlore.dev>
In-Reply-To: <444607@nixpkgs.nixlore.dev>
References: <444607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444607#issuecomment-3316073382
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks everyone for handling this.

Ideally, the package should be passing `finalAttrs.finalPackage` to the test script, but that is a bit convoluted when dealing with python packages.
Maybe add a TODO to fix that later.

In any case, the test script should probably not substitute `arelle` in the script so much, just put it in `nativeBuildInputs` and use it from the PATH
(of course, when you need the path for `empty-instance.xml` you can still substitute).

Also, I don't think we should check the executables' existence and the mainProgram.
