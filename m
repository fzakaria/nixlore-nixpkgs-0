From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbofihe: mark as broken on aarch64
Date: Mon, 23 Nov 2026 07:27:42 +0000
Message-ID: <588775.c7094351897@nixpkgs.nixlore.dev>
In-Reply-To: <588775@nixpkgs.nixlore.dev>
References: <588775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588775#issuecomment-7094351897
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Specifically regarding build time hydra failures i only see that aarch64-darwin has a problem: https://hydra.nixos.org/build/349471349/step/3/log

I've looked into this, only aarch64-darwin actually fails and its hydra logs only reveal a quickly fixable hardcoded gcc. after fixing that, indeed there are unaligned pointers but aarch64-linux doesn't fail. I've upstreamed a 1-line change patch and fixed that here: https://github.com/NixOS/nixpkgs/pull/591992
