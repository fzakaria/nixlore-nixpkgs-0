From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyguard: 2.3.3 -> 2.3.4
Date: Sun, 08 Feb 2026 12:00:34 +0000
Message-ID: <488073.c3867063094@nixpkgs.nixlore.dev>
In-Reply-To: <488073@nixpkgs.nixlore.dev>
References: <488073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488073#issuecomment-3867063094
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have used nixpkgs-review-gha's upterm functionality to connect to an ARM64 machine and then manually run `$(NIXPKGS_ALLOW_UNFREE=1 nix-build -A keyguard.mitmCache.updateScript)` which generated this:
[arm64-deps.json](https://github.com/user-attachments/files/25160965/arm64-deps.json)

I then merged this on top of the existing [deps.json](https://github.com/r-ryantm/nixpkgs/blob/a0db00623d93121bdcd9753124e5ad899d922af5/pkgs/by-name/ke/keyguard/deps.json) from this PR using `jq -s '.[0] * .[1]' pkgs/by-name/ke/keyguard/deps.json arm64-deps.json`, which resulted in:
[merged-deps.json](https://github.com/user-attachments/files/25160971/merged-deps.json)

I am not sure why there is a mismatch between the version of some dependencies, like `androidx/activity#activity-compose/1.12.2` from `arm64-deps.json` vs. `androidx/activity#activity-compose/1.12.3` from the original file.

But in any case the package built successfully locally on my amd64 machine and I trigger another nixpkgs-review-gha run after I push the merged-deps.json.
