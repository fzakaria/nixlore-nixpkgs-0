From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/espanso: service requires restart after login
Date: Fri, 21 Nov 2025 00:47:49 +0000
Message-ID: <463578.c3560824033@nixpkgs.nixlore.dev>
In-Reply-To: <463578@nixpkgs.nixlore.dev>
References: <463578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463578#issuecomment-3560824033
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No your initial diagnosis is definitely correct:

https://github.com/NixOS/nixpkgs/blob/89c2b2330e733d6cdb5eae7b899326930c2c0648/nixos/modules/services/desktops/espanso.nix#L34

`default.target` is also a totally ambiguous target since it can mean anything. This service really should be changed to bind on `graphical-session.target`.
