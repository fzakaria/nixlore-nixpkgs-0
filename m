From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad_1_{9,10,11}: use buildGo126Module
Date: Tue, 01 Sep 2026 23:18:53 +0000
Message-ID: <558842.r5084023266@nixpkgs.nixlore.dev>
In-Reply-To: <558842@nixpkgs.nixlore.dev>
References: <558842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558842#pullrequestreview-5084023266
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

seems reasonable. we are not familiar with nomad, so we can only test by building and running the nixos tests for each version, and that seems fine. (tangential: it looks like nothing actually plumbs the individual versions into the nixos test, you have to do that yourself. probably something that should be fixed. see the kanidm test for an example.)

it seems like upstream upgraded to go 1.26 for their enterprise releases in [1.11.4](https://github.com/hashicorp/nomad/releases/tag/ent-changelog-1.11.4) and [1.10.10](https://github.com/hashicorp/nomad/releases/tag/ent-changelog-1.10.10), and i can see nothing to indicate that they had any issues with their upstream pr at https://github.com/hashicorp/nomad/pull/27685 outside of a test update (which we seem to be fine here since the packages build). either way, i don't think we really have another option here; despite the comment about pinning which go version nomad uses in the file because it has caused problems in the past, we kinda have to update since go 1.25 will be removed soon.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
