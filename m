From: "sophiebsw" <sophiebsw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: use buildFHSEnv to fix krisp
Date: Sun, 26 Jul 2026 04:21:44 +0000
Message-ID: <544831.c5082006723@nixpkgs.nixlore.dev>
In-Reply-To: <544831@nixpkgs.nixlore.dev>
References: <544831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544831#issuecomment-5082006723
X-GitHub-Login: sophiebsw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On Darwin, the first override returns the replacement, but a replacement created from pkgs.discord.unwrapped.overrideAttrs still exposes the original package through its own passthru.unwrapped. A second override based on first.unwrapped therefore starts from the original again and loses the first change

I believe this is due to the nature of exposing it through passthru, as I'm pretty sure passthru is intentionally unaffected by overrides (correct me if I'm wrong).

I'm not certain what the best solution here is, honestly. I'm pretty sure that trying to expose `unwrapped` as a non-passthru attribute will cause infinite recursion in the case where it isn't wrapped. I suppose what we could do is have a minimal derivation (`runCommandWith` or something) wrapping the inner unwrapped derivation when not using `buildFHSEnv`, and then expose `unwrapped` as an attribute of that?
