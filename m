From: "pheki" <pheki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pinchflat: add option to override timeZone
Date: Tue, 14 Oct 2025 02:31:02 +0000
Message-ID: <443248.c3399883072@nixpkgs.nixlore.dev>
In-Reply-To: <443248@nixpkgs.nixlore.dev>
References: <443248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443248#issuecomment-3399883072
X-GitHub-Login: pheki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then wouldn't defaulting to UTC be the cleaner solution?

I personally think that not setting `TZ` if `config.time.timeZone` is unset is slightly better as we're not duplicating the default that already lives in the pinchflat repo, altough that's more personal style and I don't know if NixOS has any guidelines about this.

> In any case: would defaulting to UTC work for you?

Yes, it should work fine.

> If not, would setting the container's TZ work?

Yeah I did set `config.time.timeZone` in the container (a few months back, found this issue recently by coincidence), it's just a bit annoying as I have been using declarative containers for a while and this is the first time I've seen a service require the global timezone to not be null, which is a valid value for the option. It was one more error to figure out and all and I figured it might also be annoying for future users.

I can also see the use-case for overriding the timeZone, but that's not an issue when using containers (I agree it does not fix the issue).
