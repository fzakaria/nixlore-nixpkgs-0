From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] darwin: installBinaryPackage Add install darwin binary tests
Date: Mon, 15 Sep 2025 06:27:28 +0000
Message-ID: <441396.c3290667488@nixpkgs.nixlore.dev>
In-Reply-To: <441396@nixpkgs.nixlore.dev>
References: <441396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441396#issuecomment-3290667488
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@afh I am thinking about exploring rewriting these as $package.passthru.tests. It seems to me from the docs that [runCommand](https://nixos.org/manual/nixpkgs/stable/#tester-runCommand) might actually be enough to run this test without having to resort to virtual machines (as all it is doing is running the installer and checking a checksum. That would enable building the tests only on darwin, which is where they belong anyway and should remove all unforeseen problems with unpacking something that can only be unpacked on darwin (because of dependencies).
