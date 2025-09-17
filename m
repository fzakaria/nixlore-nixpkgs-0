From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pinchflat: add option to override timeZone
Date: Wed, 17 Sep 2025 10:02:23 +0000
Message-ID: <443248.c3302254962@nixpkgs.nixlore.dev>
In-Reply-To: <443248@nixpkgs.nixlore.dev>
References: <443248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443248#issuecomment-3302254962
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes the issue is because `config.time.timeZone` is unset. I'm okay with another way to solve this but that's all I could think of.

Ah, got it. 

IMO it would be nicer to check if that option is null before adding it to the `Environment`, and maybe adding a warning in that case, and use the `extraConfig` hatch; but that's because I *assume* this is rather uncommon. I also have no idea how all of this interacts with `TZ_DATA_PATH`.

Would that be OK with you?
