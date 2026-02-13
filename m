From: "cyrusknopf" <cyrusknopf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turingdb: init at 1.20
Date: Fri, 13 Feb 2026 10:54:55 +0000
Message-ID: <485369.rc2803611143@nixpkgs.nixlore.dev>
In-Reply-To: <485369.rc2803477075@nixpkgs.nixlore.dev>
References: <485369@nixpkgs.nixlore.dev> <485369.rc2803477075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485369#discussion_r2803611143
X-GitHub-Login: cyrusknopf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turingdb/package.nix b/pkgs/by-name/tu/turingdb/package.nix

Can you clarify what you mean by "download"? All required source files are already present in the repo as either tars containing sources or git submodules. The `dependencies.sh` script simply orchestrates the building of those dependencies with CMake in a way that was found compatible for the final `turingdb` binary.

I think it may be possible to skip this `dependencies.sh` stage and pull prebuilt from nixpkgs, but I'd have to do some testing locally and I've already raised concerns that the versions of the packages that are pulled from nixpkgs are different from those which we expect (without testing I am not yet sure what (if any) the consequences are for the final binary). Moreover, we have custom forks (present as submodules, built by `dependencies.sh`) for some dependencies such as `minio` which we would need to package for nix if we do want to be so pure.

Ultimately I would love to be as inline with the expected Nix approach as you would.
