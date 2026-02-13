From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turingdb: init at 1.20
Date: Fri, 13 Feb 2026 10:38:40 +0000
Message-ID: <485369.rc2803543799@nixpkgs.nixlore.dev>
In-Reply-To: <485369.rc2803477075@nixpkgs.nixlore.dev>
References: <485369@nixpkgs.nixlore.dev> <485369.rc2803477075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485369#discussion_r2803543799
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turingdb/package.nix b/pkgs/by-name/tu/turingdb/package.nix

Hello,

Using a script that downloads dependencies during the build is not considered good practice and is not compatible with how Nix works. In Nix builds, all dependencies must be declared explicitly and upfront. Network access is disabled during the build phase by design. This is a core principle of Nix and one of the reasons it enables reproducible builds: the build environment can be recreated anywhere, at any time, with identical inputs.

Using a fixed-output derivation to fetch dependencies dynamically would technically be possible, but in this context it would defeat the purpose and go against Nix best practices.

Vendoring dependencies also raises concerns. There is no need to rebuild tools like bison, flex, curl, etc., since they are already packaged, compiled, and maintained within Nixpkgs. Rebuilding them locally would duplicate effort and reduce efficiency.

If every package in Nix were to build its own private copy of common dependencies, the ecosystem would quickly become unmanageable, slower to build, less secure and far less optimal.

Happy to adjust the PR to align with the expected Nix approach.
