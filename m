From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove empty with lib.maintainers and lib.maintainers
Date: Mon, 28 Jul 2025 08:35:13 +0000
Message-ID: <428974.r3061229006@nixpkgs.nixlore.dev>
In-Reply-To: <428974@nixpkgs.nixlore.dev>
References: <428974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428974#pullrequestreview-3061229006
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Thanks for your first PR!

A few comments:

1. Did you make these changes manually, or did you use a script? Given the number of modifications, I assume it was scripted. If so, could you please share the script you used?
2. I am a bit unsure about the changes. On one hand, reducing code is a good thing. On the other hand, it introduces a risk: future contributors might revert to using `[ lib.maintainers.<username> ]` instead of `with lib.maintainers; [ <username> ]`. It is not a big deal in the end, but perhaps future contributors might unintentionally revert to the old form, possibly triggering never-ending repetitive PRs to re‑standardize.

In my own opinion, I do not believe this PR adds enough functional value to merit merging. It will increase noise during git bisect. It might be best to defer or close it unless there is a compelling rationale behind the benefit.
