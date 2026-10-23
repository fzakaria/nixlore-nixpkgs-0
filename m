From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.xpad-noone: install module through modules_install
Date: Fri, 23 Oct 2026 09:17:17 +0000
Message-ID: <576469.c6361620590@nixpkgs.nixlore.dev>
In-Reply-To: <576469@nixpkgs.nixlore.dev>
References: <576469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576469#issuecomment-6361620590
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The change itself looks fine but also uhh what the fuck is this and why are we shipping it?

`xpad-noone` is needed for users who want to use `xone` alongside legacy Xbox and Xbox 360 controllers.

The in-tree `xpad` driver supports both legacy and newer Xbox controllers, but it conflicts with `xone`, which is why `xone` blacklists `xpad`. Unfortunately, `xone` does not provide support for older Xbox and Xbox 360 controllers.

`xpad-noone` solves this by providing a modified version of `xpad` with Xbox One controller support removed. This allows both drivers to coexist: `xone` handles Xbox One/Series controllers, while `xpad-noone` handles legacy controllers.
