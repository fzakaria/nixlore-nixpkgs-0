From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: add OBJC_DISABLE_INITIALIZE_FORK_SAFETY for darwin sage-env
Date: Sat, 01 Aug 2026 12:28:37 +0000
Message-ID: <547958.c5151421486@nixpkgs.nixlore.dev>
In-Reply-To: <547958@nixpkgs.nixlore.dev>
References: <547958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547958#issuecomment-5151421486
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That being said, it's surprising that you could just source `sage-env` at all, as this used to cause a world of pain when done in `sage-env.nix`. Perhaps this is because most environment variables set by upstream `sage-env` get overwritten by our version of sage-env.

Either way, it's better to go with the narrower fix for now, exporting `OBJC_DISABLE_INITIALIZE_FORK_SAFETY=YES` in `sage-env.nix` if we're on Darwin. I don't mind a runtime platform check, as done upstream.
