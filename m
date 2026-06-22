From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune_3: 3.21.1 -> 3.24.0
Date: Mon, 22 Jun 2026 11:04:32 +0000
Message-ID: <525323.c4767595139@nixpkgs.nixlore.dev>
In-Reply-To: <525323@nixpkgs.nixlore.dev>
References: <525323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525323#issuecomment-4767595139
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a complication in this plan in that we cannot freely mix packages built with two versions of dune. The installation layout and build rules are possibly subject to change between dune versions so we must always use the newer version of dune.

Dune makes this easier by keeping backwards compatibility a priority. However in cases like rocq, this is vastly undermaintined. If @vbgl is indeed correct and there is a regression in dune for rocq projects then we need to fix it in dune first allowing all OCaml and rocq packages to update simultaneously.

OTOH we could attach a version of dune to mkOCamlPackages, and override it only for Rocq, but this seems heavy handed and difficult to maintain.

I still don't have an understanding on what is going wrong with elpi at the moment and if this is the only issue with dune 3.22. I would investigate further, but I have limited time to work on Rocq-specific things. I'd appreciate if others can shed some light on it until I can get around to it.
