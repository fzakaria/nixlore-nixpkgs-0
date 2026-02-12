From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: enable `strictflexarrays1` hardening flag by default
Date: Thu, 12 Feb 2026 19:05:24 +0000
Message-ID: <473648.c3892861640@nixpkgs.nixlore.dev>
In-Reply-To: <473648@nixpkgs.nixlore.dev>
References: <473648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473648#issuecomment-3892861640
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsExtraHardening.stdenv` != `stdenv` on `aarch64-linux`. This broke the bootstrap, I believe it was stage 1 or 2. The problem is that the bootstrap for aarch64-linux hasn't been updated in 3 years, it has been using GCC 12 which does not support `-fstrict-flex-arrays=1`. GCC 13 and newer supports it, the fix is to merge #489675 since that bumps the bootstrap to the latest.
