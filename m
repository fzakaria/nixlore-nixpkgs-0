From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fingerd: init at 0.2.2-unstable-2025-11-20 and add NixOS module
Date: Wed, 06 May 2026 03:21:00 +0000
Message-ID: <515621.c4384827579@nixpkgs.nixlore.dev>
In-Reply-To: <515621@nixpkgs.nixlore.dev>
References: <515621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515621#issuecomment-4384827579
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails on `x86_64-linux` as it doesn't seem that you can use `setcap` in a regular Nix build (that would be pretty easy privilege esc after all)—looks like you should instead create a setcap wrapper with the NixOS option `security.wrappers.fingerd`.
