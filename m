From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/immich: add machine-learning acceleration options
Date: Sun, 31 May 2026 17:08:55 +0000
Message-ID: <516980.rc3330612337@nixpkgs.nixlore.dev>
In-Reply-To: <516980.rc3330375538@nixpkgs.nixlore.dev>
References: <516980@nixpkgs.nixlore.dev> <516980.rc3330375538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516980#discussion_r3330612337
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/immich.nix b/nixos/tests/web-apps/immich.nix
> @@ -45,6 +46,7 @@
>      machine.wait_for_open_port(2283) # Server
>      machine.wait_for_open_port(3003) # Machine learning
>      machine.succeed("curl --fail http://localhost:2283/")
> +    machine.succeed("systemctl show immich-machine-learning.service -p Environment | grep HSA_OVERRIDE_GFX_VERSION=11.0.0")

Agreed, I removed the env-only assertion and switched the existing VM test to check the machine-learning service `/ping` endpoint instead; full GPU inference still needs matching hardware, so this test avoids pretending to validate ROCm.
