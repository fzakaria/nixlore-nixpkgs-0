From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kopia: 0.20.1 -> 0.21.1
Date: Thu, 31 Jul 2025 06:09:19 +0000
Message-ID: <429323.c3138672331@nixpkgs.nixlore.dev>
In-Reply-To: <429323@nixpkgs.nixlore.dev>
References: <429323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429323#issuecomment-3138672331
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any idea why kopia-ui gets auto-updated by the bot while kopia doesn't?

I believe that's due to `updateScript = gitUpdater { rev-prefix = "v"; };`.

Looking at auto-updater logs, it looks like it does notice the update, but doesn't update the vendor hash. https://r.ryantm.com/log/kopia/2025-07-25.log
I suppose it probably tries to build, notices the build failure, then doesn't open a PR. Though some notif would still be nice I think.

Dropping it or replacing it by `updateScript = nix-update-script { };` should fix it I think. In the case of dropping - if I understand correctly - it defaults to `nix-update`, which updates `vendorHash` properly when I run it locally
