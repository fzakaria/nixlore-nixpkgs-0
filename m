From: "Daaboulex" <Daaboulex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: use upstream Vulkan layer names
Date: Tue, 24 Nov 2026 23:42:01 +0000
Message-ID: <592721.c7147696711@nixpkgs.nixlore.dev>
In-Reply-To: <592721@nixpkgs.nixlore.dev>
References: <592721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592721#issuecomment-7147696711
X-GitHub-Login: Daaboulex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit that fixed it is this one: https://github.com/flightlessmango/MangoHud/commit/5754ca13ee2cdf19a76b4fc79dd914a58d6371f5. It went straight to master without a PR, that's why you couldn't find it in the changelog. It's in v0.7.0, not in v0.6.9-1.

The loader change means that when two layers have the same name, the loader keeps only the first one it finds. The thing is that MangoHud's 32-bit and 64-bit layers used to share one name, so the game could get the wrong one. The commit gives each layer its own name. Today, with the nixpkgs rename on top, some tools don't find it at all because they expect MangoHud's original names.

You can find it in the test output in the PR, here is the exact log (old = nixpkgs today, new = this PR, same = one shared name like before the commit):

```
old  32-first  vt64 exit=0 Insert instance layer "VK_LAYER_MANGOHUD_overlay_64_x86_64"
old  32-first  vt32 exit=0 Insert instance layer "VK_LAYER_MANGOHUD_overlay_32_x86"
old  64-first  vt64 exit=0 Insert instance layer "VK_LAYER_MANGOHUD_overlay_64_x86_64"
old  64-first  vt32 exit=0 Insert instance layer "VK_LAYER_MANGOHUD_overlay_32_x86"
new  32-first  vt64 exit=0 Insert instance layer "VK_LAYER_MANGOHUD_overlay_x86_64"
new  32-first  vt32 exit=0 Insert instance layer "VK_LAYER_MANGOHUD_overlay_x86"
new  64-first  vt64 exit=0 Insert instance layer "VK_LAYER_MANGOHUD_overlay_x86_64"
new  64-first  vt32 exit=0 Insert instance layer "VK_LAYER_MANGOHUD_overlay_x86"
same 32-first  vt64 exit=0 NO MangoHud layer inserted
same 32-first  vt32 exit=0 Insert instance layer "VK_LAYER_MANGOHUD_overlay"
same 64-first  vt64 exit=0 Insert instance layer "VK_LAYER_MANGOHUD_overlay"
same 64-first  vt32 exit=0 NO MangoHud layer inserted
```

Thanks for the quick response. Sorry if I take a little while to reply as its quite late here, but tomorrow I'm more than glad to keep helping.
