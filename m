From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.triton: always support ROCm
Date: Sun, 24 Aug 2025 18:44:26 +0000
Message-ID: <436500.c3218297382@nixpkgs.nixlore.dev>
In-Reply-To: <436500@nixpkgs.nixlore.dev>
References: <436500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436500#issuecomment-3218297382
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Late-binding ROCm sounds great! UX question: AFAIU in the current implementation the user is expected to know they need to start Python with ROCM_PATH set; how do you see us communicating or alleviating that?

For libamdhip64: it can pick it up from `hipconfig` in path too. `clr` provides hipconfig in PATH and sets HIP_PATH so I think in typical usage there's no change needed at the use site.

A case that could break is nixpkgs with `enableRocm = true` + python3 + triton + no other ROCm packages. Release notes entry calling this out?
