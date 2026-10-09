From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buzz-desktop: init at 0.5.28
Date: Fri, 09 Oct 2026 10:04:07 +0000
Message-ID: <571723.c6078731446@nixpkgs.nixlore.dev>
In-Reply-To: <571723@nixpkgs.nixlore.dev>
References: <571723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571723#issuecomment-6078731446
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @mulatta, the GPU change is in

I'll move compute sharing (mesh-llm) to a follow-up PR, so this one only depends on #570552 .. so it will be smaller.
.
The size comes from 
- building from source
- macOS Support
- update script: nix-update alone would pick the repo's newest tag, more maintenance without.
- tests: run 3500+,  the few that can't work in the sandbox are skipped, each with a comment

All of it is needed: nixpkgs builds from source, the macOS app only works as a signed bundle, and the update script keeps updates to a single command.

The patches are a bit concerning for me as well. Two of them come from block/buzz#7153: adding AI agents is a core feature of Buzz, and the app downloads a Node.js for it that can't run on NixOS, so the patches let it use nixpkgs' Node.js. That PR isn't merged yet, and block/buzz rarely merges outside PRs; I'll push for it there. If the patches break before then, I can drop them, and agents then come from nixpkgs instead of Buzz's installer, trade off would be that you need to update if Buzz ever requires a newer one than nixpkgs has.
