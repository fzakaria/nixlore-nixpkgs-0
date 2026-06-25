From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: deprecate shell_interact()
Date: Thu, 25 Jun 2026 17:20:23 +0000
Message-ID: <535097.c4802322326@nixpkgs.nixlore.dev>
In-Reply-To: <535097@nixpkgs.nixlore.dev>
References: <535097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535097#issuecomment-4802322326
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for what it's worth, i think my nspawn version seemed to fare a bit better in that regard (no longer would prevent you from re-entering such a session - i think we had an open ticket on that for QEMU here somewhere).

I know that we don't have the painful backdoor and thus it's likely better.

However, isn't it better to have a single place you can tell people to go to for this use-case? As you said yourself, it wasn't clear what the better option was and the easiest way to do that is by having one.

The reason I prefer the SSH-part is that you don't need to use the terminal from your test-driver for that, so you can run commands while having SSH sessions (and the machines' consoles log in there, so having another shell doesn't help).

Also, you can even use the breakpoint functionality to halt the test inside the sandbox, enter the Nix sandbox, connect to the Python interpreter via remote_pdb inside the sandbox to debug the `testScript` and I'd argue using a shell inside that is annoying and you can have one window for debugging testScript and one window for SSHing into machines for tests __inside__ a nix-build.

So my point is, shell_interact() is the weaker primitive and for one of the two backends it's poorly implemented. Hence my proposal to deprecate it.
