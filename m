From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: Use runtime instruction dispatch for massive speedups
Date: Tue, 12 May 2026 20:29:02 +0000
Message-ID: <518204.c4434515978@nixpkgs.nixlore.dev>
In-Reply-To: <518204@nixpkgs.nixlore.dev>
References: <518204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518204#issuecomment-4434515978
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yuannan

> this comment is way too big

Comments are good. Everything that is non-obvious should be commented. Otherwise the next person (of which there are many in a multi-maintainer project like nixpkgs) will ask themselves "why are there `.so` files in `lib/`", and waste their and others' time making a change to something that is as it should be.

If you know a shorter way to convey the same information, happy to use that though!

> I would also personally put it under an attr to enable this extra support if users wishes to do so

I don't understand, to me it's a clear bug the way it was so far (running 13x slower than it should). If we want to make something an option, we should make the slow way an option. We also don't disable AVX video accelecation in browsers etc by default (otherwise videos would play at 5 FPS), or glibc's architecture optimisations. I believe we're using runtime performance dispatch whenever a project can do it.

I cannot really come up with a motivation why somebody would want it to be slower.

Beyond that, it doesn't seem very environmentally friendly to do the same thing with 13x more resource waste by default, especially when the fast way is endorsed by the upstream project.

> I do know that llama-cpp is popular package so this could actually add up to quite a decent bit of extra data.

Extra data for whom? For the user? Or are you worried about NixOS binary cache downloads? If the latter, I think that's not to worry about; there are plenty of packages that are much larger, more popular, and more frequently updated than `llama-cpp` (e.g. Chromium and FIrefox). The additional 17 MB for this speedup will not make a noticeable difference in egress cost.
