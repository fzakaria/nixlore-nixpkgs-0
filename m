From: "OFFTKP" <OFFTKP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] felix86: init at 26.04
Date: Thu, 16 Apr 2026 22:11:14 +0000
Message-ID: <499514.c4263745943@nixpkgs.nixlore.dev>
In-Reply-To: <499514@nixpkgs.nixlore.dev>
References: <499514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499514#issuecomment-4263745943
X-GitHub-Login: OFFTKP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eljamm Okay, I think I fixed the problem. The updated rootfs repo should build the image correctly using the BuildAll script, just comment out the ones you don't need.

The bug was because of a removed apt package, and I didn't have `set -e` on so it would not fail.

Anyway, this brings a question in mind. If Nix wants to have reproducible packages, how do we tackle the fact that apt may remove or update packages when building the rootfs?
