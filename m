From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparmor-utils: fix cross compilation
Date: Mon, 05 Jan 2026 16:27:51 +0000
Message-ID: <477031.c3711174178@nixpkgs.nixlore.dev>
In-Reply-To: <477031@nixpkgs.nixlore.dev>
References: <477031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477031#issuecomment-3711174178
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see `.aa-remove-unknown-wrapped` and `aa-decode` have a different shebang now, the rest is identical other than nix store paths according to diffoscope.

i don't _think_ it would have changed the behavior in any notable way, but it is kind of strange. i've fixed up the `buildInputs` to use `runtimeShellPackage` (i.e. `bashNonInteractive`) instead of `bash` so that the interpreters are _all_ identical to what they were before.
