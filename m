From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchShebangs: fails with "chmod: [script]: new permissions are [...], not [...]"
Date: Mon, 17 Nov 2025 09:41:17 +0000
Message-ID: <462298.c3540823129@nixpkgs.nixlore.dev>
In-Reply-To: <462298@nixpkgs.nixlore.dev>
References: <462298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462298#issuecomment-3540823129
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> likely never produced an issue

It produced an issue for me! I discovered this after investigating a real failure in a real derivation I wrote. See https://github.com/bmillwood/imitation-game/commit/8ca3b7f6f8b341a97244748fb0c799057de135e9 where I work around it.

I also don't think it's that subtle -- the build will fail about half the time when you have a read-only script and a mode 777 script both being patched by the same `patchShebangs`. Neither mode 555 nor mode 777 are very common, but they're hardly unheard of. It's not especially surprising to me that I'm the first person to find and diagnose this issue that's been in unstable for a few months, but I'm sure it would show up elsewhere sooner or later.
