From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Tue, 30 Sep 2025 08:11:39 +0000
Message-ID: <447265.c3350560474@nixpkgs.nixlore.dev>
In-Reply-To: <447265@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265#issuecomment-3350560474
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mirkolenz This is because you globally install nix-update and writeShellScript will force you run in bash and it reads your global installed apps.

Don't use writeShellScript, use writeScript instead. Because you shebang is `#!/usr/bin/env nix-shell`, not `#!/usr/bin/env bash`.

Try run `nix-build -A claude-code.updateScript && cat ./result` you'll find why this works in your computer, but not working in other's computer. That's also the reason I recommend everyone to use `nix-shell --pure`.
