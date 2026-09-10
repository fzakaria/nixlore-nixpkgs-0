From: "llewis1234" <llewis1234@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-agent init
Date: Thu, 10 Sep 2026 14:52:33 +0000
Message-ID: <555971.rc3980370465@nixpkgs.nixlore.dev>
In-Reply-To: <555971.patch.84da5ad046b7@nixpkgs.nixlore.dev>
References: <555971@nixpkgs.nixlore.dev> <555971.patch.84da5ad046b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555971#discussion_r3980370465
X-GitHub-Login: llewis1234
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -430,6 +430,7 @@
>    ./security/rtkit.nix
>    ./security/run0.nix
>    ./security/soteria.nix
> +  ./security/step-agent.nix

Following up on #discussion_r3858673952 — this got registered, but I think at the wrong path.

Module lives at `nixos/modules/services/security/step-agent.nix`, but the `module-list.nix` entry added is:

./security/step-agent.nix

which resolves to `nixos/modules/security/step-agent.nix` — doesn't exist. `services.step-agent` isn't reachable right now:

error: path '.../nixos/modules/security/step-agent.nix' does not exist

Should be:

./services/security/step-agent.nix
