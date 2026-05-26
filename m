From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix tmpfiles errors when mount is noatime
Date: Tue, 26 May 2026 18:58:00 +0000
Message-ID: <523026.r4366639875@nixpkgs.nixlore.dev>
In-Reply-To: <523026@nixpkgs.nixlore.dev>
References: <523026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523026#pullrequestreview-4366639875
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@PaulGrandperrin The systemd package's patch policy does not say that you must vendor the patch file into nixpkgs. All it says is the circumstances when it's acceptable to patch systemd, not that those patches have to be vendored in-tree. In fact the nixpkgs documentation says the opposite: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches

> In the interest of keeping our maintenance burden and the size of Nixpkgs to a minimum, patches already merged upstream or published elsewhere _should_ be retrieved using `fetchpatch2`:

(though I think that's slightly outdated and now `fetchpatch` is generally preferred over `fetchpatch2`)

The instructions in the lines following the policy about rebasing and formatting the patches are just for the patches that we *do* have to vendor.

Other than that, these patches have been accepted upstream to fix a bug. I think they clearly qualify for the patch policy and this is good to merge once the vendoring has been changed to fetching.
