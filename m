From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] keycloak: add plugin, updates, and support for Unix socket auth
Date: Sat, 10 Jan 2026 22:15:54 +0000
Message-ID: <472219.c3733619567@nixpkgs.nixlore.dev>
In-Reply-To: <472219@nixpkgs.nixlore.dev>
References: <472219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472219#issuecomment-3733619567
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `services.keycloak.database.createLocally` is weird. I don't think the option should care if host is set or not. Also local DBs should use unix socket like for many other modules. Maybe we can retrofit that in another PR with a backwards incompatible change?

Agreed that `createLocally` is weird, it's confusing to silently ignore `createLocally = true` when `host` isn't `"localhost"`​. I was trying to maintain backwards compatibility in this PR by only adding support for `host = "/path"`​-style Unix sockets, which didn't work at all before. Not 100% sure, but existing configurations should be unaffected.

Would you be okay merging this as-is, so there is a documented way to use Unix sockets right now? I can follow up with a separate PR that refactors `createLocally` to use Unix sockets by default (which would be breaking). I guess the alternative is to remove the Unix socket stuff from this PR entirely.
