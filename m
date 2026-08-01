From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrocket: 23.09 -> 24.12
Date: Sat, 01 Aug 2026 14:26:08 +0000
Message-ID: <534150.rc3695794544@nixpkgs.nixlore.dev>
In-Reply-To: <534150.patch.6704a346c053@nixpkgs.nixlore.dev>
References: <534150@nixpkgs.nixlore.dev> <534150.patch.6704a346c053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534150#discussion_r3695794544
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrocket/package.nix b/pkgs/by-name/op/openrocket/package.nix

As I have said if you have `__darwinAllowLocalNetworking = true;` AND if you build without a sandbox (which is how Hydra does it), it builds successfully. So it is only as broken as every other package that uses `__darwinAllowLocalNetworking`. So I recommend removing not marking it as broken.

Just for reference:
`nixpkgs-review-gha` was able to build it if I turned off the sandbox:
https://github.com/TomaSajt/nixpkgs-review-gha/actions/runs/30703354188/job/91378102668

If I had it on `relaxed`, it failed:
https://github.com/TomaSajt/nixpkgs-review-gha/actions/runs/30703963556/job/91379724467
