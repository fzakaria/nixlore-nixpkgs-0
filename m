From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/minfeatures: init from minver.nix
Date: Fri, 22 Aug 2025 18:08:39 +0000
Message-ID: <433057.c3215201949@nixpkgs.nixlore.dev>
In-Reply-To: <433057@nixpkgs.nixlore.dev>
References: <433057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433057#issuecomment-3215201949
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To be clear, I’m not really opposed to the PR in the current form, I think it’s fine – I think we just differ on whether it makes a helpful difference in terms of our communication, and whether we’d even be doing the things it does at all (like checking for 2.18) in an era where we communicate an explicit list of supported implementation releases or required features.

One thing that we didn't discuss, yet: This change might not communicate this to users, but it actually communicates it in-tree. Without this change, it would be easily possible to re-introduce some concepts like `nixVersions.minimum`, which is based on that "minimum version as a value". Equally, other checks across the tree could be introduced with this value present. With this change, this is not easily possible, everyone thinking along these lines has to think about the implications of `minfeatures.nix` already.

Since there were no objections so far, but two approvals, I'll merge it. If we find out we end up needing *something else* later on - then we can still change it. But I'd say this is the best idea we currently have for how it *should* be.
