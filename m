From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Sun, 21 Dec 2025 19:00:46 +0000
Message-ID: <456521.c3679297448@nixpkgs.nixlore.dev>
In-Reply-To: <456521@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#issuecomment-3679297448
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Panel build seems to fail with
```bash
ERROR   stderr)        error:
ERROR   stderr)        Failed assertions:
ERROR   stderr)        - The following users have a primary group that is undefined: redis-pterodactyl-panel
ERROR   stderr)        Hint: Add this to your NixOS configuration:
ERROR   stderr)          users.groups.redis-pterodactyl-panel = {};
ERROR  failure) Child process exited with error code: 1
```
It seems like the `cfg.group` isn't getting initialized correctly.

Adding the suggested change in the error messages fixes the build, but I think this is not the intended behavior.
