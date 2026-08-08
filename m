From: "LisaScheers" <LisaScheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] freenet-core: init at 0.2.106, nixos/freenet-core: add service
Date: Sat, 08 Aug 2026 13:38:46 +0000
Message-ID: <545814.rc3740771041@nixpkgs.nixlore.dev>
In-Reply-To: <545814.rc3740236890@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev> <545814.rc3740236890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814#discussion_r3740771041
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/freenet-core.nix b/nixos/modules/services/networking/freenet-core.nix
> @@ -0,0 +1,180 @@
> [...]
> +        Restart = "on-failure";
> +        # Exit 42 also signals a fatal listener failure and must remain restartable.
> +        RestartPreventExitStatus = [ 43 ];
> +        RestartSec = 10;
> +        TimeoutStopSec = 45;
> +
> +        CapabilityBoundingSet = "";
> +        LockPersonality = true;

Added the explicit `MemoryDenyWriteExecute = false;` with the WASM JIT rationale in adfb4cc7a907. This is intentional rather than a missing hardening flag: Wasmtime needs writable-to-executable mappings when compiling contracts. The VM test also asserts that the effective unit property remains `no`.

Drafted with assistance from an LLM (OpenAI Codex, GPT-5).
