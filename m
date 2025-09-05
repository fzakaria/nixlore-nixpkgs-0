From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lixPackageSets.lix_2_9{1,2}: drop
Date: Fri, 05 Sep 2025 17:54:54 +0000
Message-ID: <426260.c3259277394@nixpkgs.nixlore.dev>
In-Reply-To: <426260@nixpkgs.nixlore.dev>
References: <426260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426260#issuecomment-3259277394
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A while ago, I came to realize that we'd have to use another pinned nixpkgs in CI for my proposal in https://github.com/NixOS/nixpkgs/pull/426260#issuecomment-3191250824 anyway: If 2.91 is dropped from master, but CI always pins that, we can't test it. So even if it was kept in 25.05, we couldn't use it. Thus, we'd have to use two pins: One to pull the older versions from 25.05 and one to pull the newer versions from unstable. I haven't come around to implementing that, yet.

This is already half-way to what you're proposing. Of course, it makes much more sense to confirm that the whole of *NixOS 24.11* can evaluate Nixpkgs 25.05, and not just any specific Nix version, which is also packaged in that release. The good thing is, that this also works around the unsupported-versions-are-marked-as-insecure problem, because these old Nix versions would **not** be marked insecure on an EOL branch anymore. Thus, we can just do this:
- Confirm that `master` evaluates fine with a pinned nixpkgs 25.05.
- Confirm that `release-25.05` evaluates fine with a pinned nixpkgs 24.11.

Doing it this way means that both Nix/Lix can freely update however they want, because the responsibility to keep Nixpkgs compatible is entirely within Nixpkgs.
