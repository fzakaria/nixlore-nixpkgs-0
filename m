From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hardware.displaylink: fix unknown driver assertion
Date: Wed, 25 Feb 2026 17:03:42 +0000
Message-ID: <491981.c3960676518@nixpkgs.nixlore.dev>
In-Reply-To: <491981@nixpkgs.nixlore.dev>
References: <491981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491981#issuecomment-3960676518
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Prince213 I believe the correct fix is to make displaylink use `services.xserver.drivers` instead of bypassing it (see https://github.com/NixOS/nixpkgs/issues/491861#issuecomment-3924789441). However, I don't own a display link device and this issue is blocking people from updating, so I submitted the smallest, most direct fix I could.

In terms of adding a separate `extraDriverNames` versus the `ignore` field, I have no preference but I also don't see why one is preferable over the other.
