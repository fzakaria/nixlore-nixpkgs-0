From: "LisaScheers" <LisaScheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] freenet-core: init at 0.2.106, nixos/freenet-core: add service
Date: Sat, 08 Aug 2026 13:39:25 +0000
Message-ID: <545814.c5226349668@nixpkgs.nixlore.dev>
In-Reply-To: <545814@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814#issuecomment-5226349668
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xyven1 Thanks for the review and for sharing the deployment experience. `services.freenet-core.package` already makes the proposed override possible, and the shown `inputs.freenet-core.packages.${pkgs.system}.freenet` assignment should work without additional module support.

I considered adding that recipe to the module documentation, but I am keeping the Nixpkgs manual focused on the reviewed, pinned Nixpkgs package rather than recommending a separate input that follows upstream's default branch. Advanced users who deliberately want that update cadence can use the override exactly as shown; the flake lock still records the chosen revision, while the in-process OTA updater remains disabled so the running binary is always selected by the Nix configuration. This also addresses the declarative-update concern raised by @Skyb0rg007 without making the external-flake path the documented default.

Drafted with assistance from an LLM (OpenAI Codex, GPT-5).
