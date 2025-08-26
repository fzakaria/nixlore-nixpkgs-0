From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: make RuntimeDirectory instanced
Date: Tue, 26 Aug 2025 20:52:07 +0000
Message-ID: <436857.c3225694720@nixpkgs.nixlore.dev>
In-Reply-To: <436857@nixpkgs.nixlore.dev>
References: <436857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436857#issuecomment-3225694720
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not entirely sure which would be "best" but personally I think I'm leaning towards the second option?

This looks good! I initially thought that it's worth preserving the higher-level `anubis` directory for info, but I guess it is very redundant.

> your suggestion is a silent breaking change (or at least I understand it this way, see below).

Yeah :/ I thought of ways to mitigate it, but IIRC, warning don't work on attrsOf submobules, only assertions do (with some effort). So I wasn't able to think of a backwards-compat preserving measure, other than error out on default value (awkward) and binding to `stateVersion` (worse).

Good point about it being able to break services silently. I thought it's less of an issue because people usually have monitoring for important stuff, but that's a very unfriendly assumption that blames my breakage onto "user error" (when there's none!). So I think I'd like to think more about the possible way to not break users more.

> A user having configured services.anubis."my-instance" = {...}, relying on default BIND and METRICS_BIND and using /run/anubis/my-instance.sock in their nginx configuration would have their setup silently broken upon rebuilding NixOS.

Yeah :/ I guess it would be possible to parametrize the config to use `config.services.anubis."my-instances".settings.BIND` instead of hardcoding, but I hardcoded it lol, and I think it would be very commonplace to hardcode it.

> https://github.com/godelized/nixpkgs/blob/133b69e23fa89f86bd7d2f6b8cfe4f4c2f5bd5b0/nixos/modules/services/networking/anubis.nix#L279-L282

I'm sorry, am I missing something? I don't quite see how that helps, because if I understand the code right, it would just strip `RuntimeDirectory` to be the part after `/run` (so before my PR, it would be `anubis`, and after my PR, it would be `anubis/${instanceName name}`. So it would still break backwards compat.
