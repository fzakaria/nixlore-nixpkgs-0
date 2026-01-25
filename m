From: "rszyma" <rszyma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airshipper: fix crash due to missing libasound2.so
Date: Sun, 25 Jan 2026 15:38:03 +0000
Message-ID: <483660.c3796845703@nixpkgs.nixlore.dev>
In-Reply-To: <483660@nixpkgs.nixlore.dev>
References: <483660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483660#issuecomment-3796845703
X-GitHub-Login: rszyma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drafted, as I think other fix is needed - the package right now doesn't work without nix-ld.

Looking at upstream (https://github.com/veloren/airshipper), they don't use `VELOREN_PATCHER` env var anymore, and now use `VELOREN_VOXYGEN_PATCHER` and `VELOREN_SERVER_CLI_PATCHER`. This has changed in  https://github.com/veloren/airshipper/commit/d8933d7f2f1141d2d4ba56e6bc54f0fb0f7e7f91. The point is, maybe `VELOREN_PATCHER` no longer has any effect?
