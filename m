From: "gigamonster256" <gigamonster256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.uploadserver: 6.0.5 -> 6.0.6
Date: Sun, 06 Dec 2026 21:51:25 +0000
Message-ID: <598247.c7465617042@nixpkgs.nixlore.dev>
In-Reply-To: <598247@nixpkgs.nixlore.dev>
References: <598247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598247#issuecomment-7465617042
X-GitHub-Login: gigamonster256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `aarch64-darwin`
> ❌ 2 packages failed to build:
> 
>     * python314Packages.uploadserver
> 
>     * python313Packages.uploadserver


seems to be a race condition when both variants run their tests at the same time and conflict on port 8000? see https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47610282269 and https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47610502043 as @yzhou216 testing __darwinAllowLocalNetworking = true; with max-jobs=1 and without. Would love to get a more experienced darwin maintainer's input on how to keep tests but prevent such issues. in the meantime ill see if i can get some sort of ephemeral port allocation working
