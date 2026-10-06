From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Bump Lua dependencies
Date: Tue, 06 Oct 2026 02:10:42 +0000
Message-ID: <570322.c6007906138@nixpkgs.nixlore.dev>
In-Reply-To: <570322@nixpkgs.nixlore.dev>
References: <570322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570322#issuecomment-6007906138
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've just merged #570699, which unchecks some of the boxes up at the top by reverting #570393. someone other than an LLM needs to do the verification that this mass removal doesn't cause issues. for anyone who wants to reland this change, i'll say the same thing i said in that revert pr:

for whoever wants to reland this: i highly recommend looking at diffoscope for these sorts of changes (unused dependency removals). the easiest way to ensure a dependency is actually unused is to compare the outputs before and after, which diffoscope is great for. if you can do this and see that for each of these, removing lua makes no change to the output (besides self-referencing store paths), you've demonstrated an extremely strong property and there is very little risk of regressions from this change. (there are also removals that might be correct that *do* cause a difference in output, but of course you still need to be able to explain *why* they're correct.)

also, if you want to remove an unused dependency, please aim to understand why it was present in the first place. for example, even if you can show there is no difference in `diffoscope` output, it might be the case that someone added the `lua` dependency to avoid using a vendored lua, and that's no longer working. the correct course of action might be to switch from a vendored lua to a nixpkgs lua. we don't want to go breaking down Chesterton's fence without knowing why it was put there in the first place.
