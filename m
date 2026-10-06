From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "treewide: drop unused lua input"
Date: Tue, 06 Oct 2026 02:02:33 +0000
Message-ID: <570699.c6007804460@nixpkgs.nixlore.dev>
In-Reply-To: <570699@nixpkgs.nixlore.dev>
References: <570699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570699#issuecomment-6007804460
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

merging, as the due diligence hasn't been done to be certain this was correct

as always, some form of this change can certainly be relanded *after* the due diligence is done to ensure each package is fine

for whoever wants to reland this: i highly recommend looking at diffoscope for these sorts of changes (unused dependency removals). the easiest way to ensure a dependency is actually unused is to compare the outputs before and after, which diffoscope is great for. if you can do this and see that for each of these, removing lua makes no change to the output (besides self-referencing store paths), you've demonstrated an extremely strong property and there is very little risk of regressions from this change

also, if you want to remove an unused dependency, please aim to understand why it was present in the first place. for example, even if you can show there is no difference in `diffoscope` output, it might be the case that someone added the `lua` dependency to avoid using a vendored lua, and that's no longer working. the correct course of action might be to switch from a vendored lua to a nixpkgs lua. we don't want to go breaking down Chesterton's fence without knowing why it was put there in the first place.
