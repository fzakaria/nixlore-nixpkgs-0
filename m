From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Reinstate boot counting
Date: Wed, 29 Oct 2025 12:42:27 +0000
Message-ID: <447173.c3461318490@nixpkgs.nixlore.dev>
In-Reply-To: <447173@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173#issuecomment-3461318490
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the great work! Is this PR ready for review or some work is still needed? 

From my initial review, I think the idea is sane, if we you tell me it's reader I'll do a deeper review. 

FYI, I tried to run the tests, but it looks to me that same are not evaluating:

```
nix-build -A nixosTests.systemd-boot.bootCountingSpecialisation
error:
       … from call site

       error: function 'anonymous lambda' called without required argument 'pkgs'
       at /home/luj/dev/nixpkgs/nixos/tests/systemd-boot.nix:900:5:
          899|     in
          900|     { pkgs, ... }:
             |     ^
          901|     runTest {
 ```
