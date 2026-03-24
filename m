From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildLakePackage, leanPackages: init
Date: Tue, 24 Mar 2026 10:45:06 +0000
Message-ID: <497946.c4117181037@nixpkgs.nixlore.dev>
In-Reply-To: <497946@nixpkgs.nixlore.dev>
References: <497946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497946#issuecomment-4117181037
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xhalo32 The .olean files are the primary consumable artifact by default — this is what `import` resolves against, and what every distribution mechanism in the Lean ecosystem ships. Mathlib is resolutely classical; most of its content is `noncomputable` and produces no native code by construction. The weak-minimax test in this PR builds both a library and an executable against mathlib without static library pre-compilation. The assertion that the package "cannot be consumed without recompiling" ([comment](https://github.com/NixOS/nixpkgs/pull/497946#issuecomment-4115658498)) is not borne out by the evidence.
