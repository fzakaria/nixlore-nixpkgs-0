From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Fri, 21 Aug 2026 18:12:17 +0000
Message-ID: <544393.c5373567059@nixpkgs.nixlore.dev>
In-Reply-To: <544393@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#issuecomment-5373567059
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is gone when I give myself the moonshine group. If I remove it and restart the service the warning comes back.

Having to add the moonshine group isn't documented anywhere and isn't a discoverable fix for sleep inhibition not working -- upstream makes the moonshine group part of the supplementary groups in the systemd service so it works OOTB. If we want to make it optional, might merit having a `inhibitSleep` boolean option, but I'd be fine just adding the supplementary group like upstream.
