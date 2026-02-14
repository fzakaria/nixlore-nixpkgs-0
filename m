From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle: don't use `/tmp` as a temp directory
Date: Sat, 14 Feb 2026 05:29:06 +0000
Message-ID: <490281.c3901109223@nixpkgs.nixlore.dev>
In-Reply-To: <490281@nixpkgs.nixlore.dev>
References: <490281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490281#issuecomment-3901109223
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for your work on this. I'll have a play around with it later, but just for my understanding, what causes this error? Is it having two running builds of isabelle on darwin at the same time, or is it just one running and then isn't cleaned up, causing the next build later to fail? How do I reproduce the error. Thank you so much again for your work!

Running two builds at the same time is the most reliable way to reproduce it, since those two builds will always run under different build users causing whichever one accesses the tmpdir second to fail. (This would often happen to me when trying to do `nixpkgs-review --systems "aarch64-darwin x86_64-darwin"`.) But it can also happen for builds run at different times if there were other things being built at the same time as one or both of them, forcing Nix to run them as a user other than `nixbld1` (since if they were run as the same user everything's fine). I suspect this is what happened on Hydra.
