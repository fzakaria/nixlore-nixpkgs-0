From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intelLlvmStdenv: init alias to intel-llvm.stdenv
Date: Tue, 28 Apr 2026 13:38:33 +0000
Message-ID: <514091.c4335742858@nixpkgs.nixlore.dev>
In-Reply-To: <514091@nixpkgs.nixlore.dev>
References: <514091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514091#issuecomment-4335742858
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CI failure is the Vet complaining about `__structuredAttrs` and `strictDeps`

As the top-level package is just `overrideCC stdenv ...`, I don't directly control those.

I could change the `stdenv` to be `(overrideCC stdenv ...).overrideAttrs { __structuredAttrs = true; strictDeps = true; }`, but that seems kinda wrong?
