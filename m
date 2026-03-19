From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: set strict error handling in installer script
Date: Thu, 19 Mar 2026 17:54:55 +0000
Message-ID: <501155.c4092145756@nixpkgs.nixlore.dev>
In-Reply-To: <501155@nixpkgs.nixlore.dev>
References: <501155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501155#issuecomment-4092145756
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For completeness: In theory, this could break a "working" config if some command in `extraInstallCommands` exists with a harmless non-zero exit code. However:

1. That's more likely to be a hidden bug.
2. This code runs when installing the bootloader so any failures here should be obvious to the user and won't translate into an unbootable system.
