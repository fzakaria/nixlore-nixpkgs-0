From: "ksf" <ksf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Mon, 08 Sep 2025 09:51:50 +0000
Message-ID: <427944.rc2329738356@nixpkgs.nixlore.dev>
In-Reply-To: <427944.rc2329266188@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev> <427944.rc2329266188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#discussion_r2329738356
X-GitHub-Login: ksf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rpp/default.nix b/pkgs/development/rocm-modules/6/rpp/default.nix

AMD doesn't update everything with every version, and the versions listed there are not the actual module versions but the associated rocm versiom. [You can see the real ones here](https://rocm.docs.amd.com/en/latest/compatibility/compatibility-matrix.html), e.g. rocFFT moved from 1.0.31 to 1.0.32 between rocm 6.3 and 6.4, but stayed at 1.0.32 from rocm 6.4.2 to 6.4.3.

Not sure whether that's actually the best way to go about things, while it unifies the absolute mess that those individual module versions are it also (corrects me if I'm wrong) changes nar hashes without any good reason, also, it differs from upstream.
