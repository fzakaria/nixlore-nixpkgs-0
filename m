From: "OrgunTheExplorer" <OrgunTheExplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: AMD Radeon RX 6700 GPU timeout and Vulkan ICD discovery failure on NixOS
Date: Wed, 31 Dec 2025 20:36:21 +0000
Message-ID: <475609.c3702868679@nixpkgs.nixlore.dev>
In-Reply-To: <475609@nixpkgs.nixlore.dev>
References: <475609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475609#issuecomment-3702868679
X-GitHub-Login: OrgunTheExplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand the issue correctly. NixOS installs multiple AMD Vulkan drivers by default. Vulkan sometimes picks the wrong one, but forcing the right one makes it work briefly. When you force the correct driver manually = the game works once, but the driver + kernel combination is unstable. After a few runs, the GPU gets stuck and resets.  

So maybe try to Force RADV when running the game and disable AMDVLK explicitly (and probably remove pkgs.amdvlk for stability). Hope I can help.
