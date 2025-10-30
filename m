From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs: pass `lib` to config function
Date: Thu, 30 Oct 2025 23:41:03 +0000
Message-ID: <457120.c3470721349@nixpkgs.nixlore.dev>
In-Reply-To: <457120@nixpkgs.nixlore.dev>
References: <457120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457120#issuecomment-3470721349
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Evaluating that pkgs argument requires computing the Nixpkgs fixpoint, which requires checking whether the derivations used in the Nixpkgs bootstrap have valid licenses.

Do you know where that happens specifically? I've got a suspicion that the infinite recursion is caused by the fact that attribute sets are strict in their keys and somewhere along the way during bootstrapping the presence or absence of a value depends on something that it shouldn't.
