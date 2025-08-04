From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Mon, 04 Aug 2025 19:19:22 +0000
Message-ID: <428972.c3152054133@nixpkgs.nixlore.dev>
In-Reply-To: <428972@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#issuecomment-3152054133
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose https://github.com/NixOS/nixpkgs/blob/be47e535b182db84f58aa88c828d6494a9b479dc/nixos/modules/services/accessibility/orca.nix#L23 is creating `systemd.services.display-manager` even when it doesn’t exist, and needs to be made conditional. We could change the condition to check both `config.systemd.services.display-manager.enable` and `config.services.displayManager.enable` together, but this seems like a bug in the Orca module to me. No other module appears to have this problem. Thanks for catching it; can you send a PR?
