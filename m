From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf: Include transitive dlopen dependencies for musl
Date: Mon, 02 Feb 2026 14:46:59 +0000
Message-ID: <475746.r3739827397@nixpkgs.nixlore.dev>
In-Reply-To: <475746@nixpkgs.nixlore.dev>
References: <475746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475746#pullrequestreview-3739827397
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I am reluctant to add that feature, because suddenly we need to walk the transitive closure of our libraries, which may be much slower.

It is also unclear to me how to handle transitive library locations. Do musl users need to provide transitive --libs, or could we somehow extract the RPATH of dependencies to resolve their own .note.dlopen entries.

Given the feature creep and complexity creep in this script, I think we also need tests. In particular in this case.
