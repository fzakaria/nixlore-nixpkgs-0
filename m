From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitrokey: relax hidapi python dep to fix build
Date: Mon, 15 Dec 2025 05:15:46 +0000
Message-ID: <470692.c3653089482@nixpkgs.nixlore.dev>
In-Reply-To: <470692@nixpkgs.nixlore.dev>
References: <470692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470692#issuecomment-3653089482
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failure of the nkfido2 firmware seems to be expected by upstream, doesn't look like they're planning on fixing it: https://github.com/Nitrokey/pynitrokey/issues/669

So we'd need to decide on a. pinning to an older pynitrokey in a separate package or b. removing the `nitrokey-fido2-firmware` from nixpkgs, probably in a separate PR. Or leaving the nitrokey-fido2-firmware package broken as-is, which would be bound to mess up someone in the future.

EDIT: Created a separate issue for nitrokey-fido2-firmware, #470930.
