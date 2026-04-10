From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankiAddons.anki-contanki: init at 1.0
Date: Fri, 10 Apr 2026 18:55:39 +0000
Message-ID: <507286.c4226059589@nixpkgs.nixlore.dev>
In-Reply-To: <507286@nixpkgs.nixlore.dev>
References: <507286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507286#issuecomment-4226059589
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @JuneStepp I patched `builtins.open` and `io.open` to handle writes in the user_files directory similar to `config.json`, and no longer made anki-contanki write to disk.
> 
> I briefly tested it on my machine without any problems, but I'm not sure if there are larger ramifications from patching `builtins.open` and `io.open`

I appreciate the cleverness of this solution, but I think it's better to keep things simple where possible. What's done currently with `config.json` is simple and predictable enough, because it is a single API function with a single use case. With `user_files`, a given add-on could be using it for anything and interacting with it in any way. What I meant with my suggestion is that this add-on could be patched, since it uses `user_files` in a similar way to how `config.json` is used.
