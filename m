From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs/fish: don't generate completions for configuration.nix(5)
Date: Wed, 29 Apr 2026 23:35:26 +0000
Message-ID: <508401.c4348263079@nixpkgs.nixlore.dev>
In-Reply-To: <508401@nixpkgs.nixlore.dev>
References: <508401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508401#issuecomment-4348263079
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This check breaks evaluation in the case that `documentation.enable == false` but `documentation.nixos.enable == true`. In this case, the `system.build.manual` attribute does not get set, because the documentation manual checks both flags, but then this fish module tries to reference the nonexistent attribute.
