From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Mon, 08 Sep 2025 14:29:14 +0000
Message-ID: <427944.rc2330435561@nixpkgs.nixlore.dev>
In-Reply-To: <427944.rc2329266188@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev> <427944.rc2329266188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#discussion_r2330435561
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rpp/default.nix b/pkgs/development/rocm-modules/6/rpp/default.nix

hiprpp tags:
https://github.com/user-attachments/assets/bcd642fc-b442-4b1c-8b0f-e43ab44a9352

Yeah it's a bit awkward that this ~~wastes store space for the source archives.~~ no it doesn't, FODs and `name` is source.

AMD's been publishing the entire package set by ROCm version for a while now, many packages within it don't even have their own versioning scheme.

Most of the rebuilding in rocmPackages can't be avoided by using a separate version for individual packages because the version number set in `rocm-core` and `clr` gets bumped and everything has that as an input.
