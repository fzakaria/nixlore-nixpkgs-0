From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: fix build without PulseAudio support
Date: Thu, 09 Jul 2026 21:02:56 +0000
Message-ID: <529290.c4929509069@nixpkgs.nixlore.dev>
In-Reply-To: <529290@nixpkgs.nixlore.dev>
References: <529290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529290#issuecomment-4929509069
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This dates back to at least [8391241](https://github.com/NixOS/nixpkgs/commit/8391241e0c90c8e5ee90d86d6cc1c9146e575768). Can you elaborate as to why you are opting out of `pulseSupport` in your configuration?

Nixpkgs provides the `config.pulseaudio` configuration knob. I am using it to get rid of the pulseaudio dependency on systems that have no need for it (e.g. headless machines / servers). It's just additional code that can fail while building, can fail during runtime and also increases the attack surface. So why have it on a headless machine if it has no useful purpose.

> Unless there is a particularly good reason to do so, I'd rather remove support for this more or less user-facing override altogether.

Sure, although personally I don't see the need for that. It doesn't seem to add much complexity to the derivation, it's just a couple of `optional`s and a couple of booleans to set, all very simple and clear. Personally, I'm glad that the knob exists even if it doesn't get regularly tested by the default nixpkgs build. Since I'm exercising this regularly, I'm also happy to fix any issues that arise from it, if I run into them.

Thanks!
