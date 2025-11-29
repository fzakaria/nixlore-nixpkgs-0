From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authelia: 4.39.12 -> 4.39.16
Date: Sat, 29 Nov 2025 16:36:19 +0000
Message-ID: <452392.c3591791487@nixpkgs.nixlore.dev>
In-Reply-To: <452392@nixpkgs.nixlore.dev>
References: <452392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452392#issuecomment-3591791487
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found the difference between the successful and failed runs on darwin:
- It succeeds if it runs with `sandbox = true`: https://github.com/nicomem/nixpkgs-review-gha/actions/runs/19786136027
- But it fails with:
  - `sandbox=false`: https://github.com/nicomem/nixpkgs-review-gha/actions/runs/19786264082
  - `sandbox=relaxed`: https://github.com/nicomem/nixpkgs-review-gha/actions/runs/19786379778

So maybe there is something in the darwin runner configuration that makes pnpm return a different hash when the build is not properly sandboxed.
But since it is working correctly in the sandbox, it should then be fine to merge.
