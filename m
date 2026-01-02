From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] units: Fix build error with GCC 15
Date: Fri, 02 Jan 2026 15:40:59 +0000
Message-ID: <476148.c3705609898@nixpkgs.nixlore.dev>
In-Reply-To: <476148@nixpkgs.nixlore.dev>
References: <476148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476148#issuecomment-3705609898
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand that this PR was preferable over #476075 due to this PR's author having taken up maintainership of `units`, but I'd prefer if existing PRs be checked before merging, and changes be combined.

As it stands, the derivation still has a quality issues, such as Python being needlessly included in `buildInputs`, and `prePatch` being used instead of `postPatch`. IIRC the shebang wrangling applied in the `prePatch` is also simply wrong, as it removes the shebang prefix.

@galenhuntington I've opened #476259 to correct these.
