From: "davidkern" <davidkern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> 0.12.2
Date: Sun, 04 Jan 2026 21:46:55 +0000
Message-ID: <428369.c3708454288@nixpkgs.nixlore.dev>
In-Reply-To: <428369@nixpkgs.nixlore.dev>
References: <428369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428369#issuecomment-3708454288
X-GitHub-Login: davidkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Danl2620 0.12.2 has fewer dependencies than 0.13.1 and some are already using nixpkgs for this build.

Out of the ones applicable to this PR the following _additional packages_ could likely be devendored:

* zstd
* wayland-protocols
* nativefiledialog-extended

And the remaining which likely cannot:

* ImGui: _nix package out of date and Tracy uses a beta version_ -- also uses a different variant of upstream and applies its own set of patches.
* Capstone: _nix package out of date and Tracy uses an alpha version_ -- Tracy uses 6.0.0-alpha5. @davidkern tried to use nixpkg's 5.0.3 but there are definitely API changes in 6.
* PPQSort: no nix package
* PackageProject.cmake: some other cmake thing from the author of CPM, no nix package

Note: I did try to devendor zstd already, but it did not get picked up properly. Other dependencies I tried were as simple as adding to buildInputs and removing from the cpm dependencies (assuming the cpm source flags are being used, which has not been merged here yet). I'm sure these additional packages can be devendored, but each will take a bit of attention to do.
