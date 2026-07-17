From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npc: init at 1.0.0
Date: Fri, 17 Jul 2026 18:01:19 +0000
Message-ID: <543008.rc3605174005@nixpkgs.nixlore.dev>
In-Reply-To: <543008.patch.a4952026d240@nixpkgs.nixlore.dev>
References: <543008@nixpkgs.nixlore.dev> <543008.patch.a4952026d240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543008#discussion_r3605174005
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/npc/package.nix b/pkgs/by-name/np/npc/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-qtm3Sdn8V5if0UPYTXlJiCiti+LQFXzZ6PbB9YS85tI=";
> +  };
> +
> +  cargoHash = "sha256-QW4CaseTLYNvOiMC4DctFnTfXaww/uXFd+zIpLrKbJ0=";
> +
> +  env = {
> +    NPC_REV = finalAttrs.src.rev;
> +    GIT_BIN = lib.getExe git;

Unfortunately this is wrong; see samestep/npc#6. What do you think is the best solution here?

1. Try sending another email on the Git mailing list to see if people respond this time?
2. Add [Jonathan Tan's one-line patch](https://lore.kernel.org/git/20250428192320.3595509-1-jonathantanmy@google.com/) to the Git package definition in Nixpkgs, and target `staging`.
3. Use that patch but only for the Git that gets fed to `npc` itself.
4. Something else?
