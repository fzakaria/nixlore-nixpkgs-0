From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npc: init at 1.0.0
Date: Fri, 17 Jul 2026 18:49:40 +0000
Message-ID: <543008.rc3605440347@nixpkgs.nixlore.dev>
In-Reply-To: <543008.rc3605174005@nixpkgs.nixlore.dev>
References: <543008@nixpkgs.nixlore.dev> <543008.rc3605174005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543008#discussion_r3605440347
X-GitHub-Login: me-and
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

>> That said, I rather expect submitting Jonathan Tan's one-line patch as a properly formatted patch to the Git mailing list would get it accepted.
> 
> Yeah I think you're right 😅 to be honest, I've had this on my TODO list for months now. Obviously the patch itself is super easy, but then I'd also have to include a regression test, and I just haven't gotten around to understanding the Git codebase's testing setup well enough to feel confident in writing and sending it...

Honestly, I'd submit it without a regression test, given it's an intermittent problem. If folk want a regression test, they can ask for one in the follow-up discussion.

(and we're not going to talk about the number of things of that ilk that have been on my todo list for ~months~ years...)

> Right, the initial clone works fine; it's the git fetch that gives the error.

Ah! Thank you! I'd misread the repro in your email and didn't spot the later commands. Let's try that...
