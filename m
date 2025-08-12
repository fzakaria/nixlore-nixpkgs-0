From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lixPackageSets.lix_2_9{1,2}: drop
Date: Tue, 12 Aug 2025 16:43:58 +0000
Message-ID: <426260.c3180179254@nixpkgs.nixlore.dev>
In-Reply-To: <426260@nixpkgs.nixlore.dev>
References: <426260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426260#issuecomment-3180179254
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Edit: Note, this is intended to start the discussion about such a policy - how long should we expect Lix versions from one release to be in following releases? I said two cycles, the general answer could also be one cycle only, ofc)

To make some concrete proposals:

**1. Default +2**

Each NixOS release's default `.stable` Lix version should be kept for two more NixOS releases.

Consequences (assuming 2.93 becomes the default in 25.11):
- Keep 2.91 for 25.05, 25.11 and 26.05, drop it in 26.11.
- Keep 2.93 for 25.11, 26.05 and 26.11.

 **2. Latest +2**

Each NixOS release's `.latest` Lix version should be kept for two more NixOS releases.

Consequences:
- Keep 2.91 for 24.11, 25.05 and 25.11, drop it for 26.05.
- Keep 2.93 for 25.05, 25.11 and 26.05.

**3. Default +1**

Each NixOS release's default `.stable` Lix version should be kept for one more NixOS release.

Consequences:
- Keep 2.91 for 25.05, 25.11, drop it in 26.05.
- Keep 2.93 for 25.11, 26.05.

**4. Latest +1**

Each NixOS release's `.latest` Lix version should be kept for one more NixOS release.

Consequences:
- Keep 2.91 for 24.11, 25.05, drop it in 25.11.
- Keep 2.93 for 25.05, 25.11.

---

This PR, dropping 2.91 right now, would be at the bottom of this list in "Latest +1". I think that might not be enough. My proposal above is "Latest +2", I think. Maybe both of "Latest +2" and "Default +1"?
