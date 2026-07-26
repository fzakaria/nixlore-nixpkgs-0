From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qBittorrent: add configFile option
Date: Sun, 26 Jul 2026 10:32:41 +0000
Message-ID: <545150.c5083095818@nixpkgs.nixlore.dev>
In-Reply-To: <545150@nixpkgs.nixlore.dev>
References: <545150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545150#issuecomment-5083095818
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I agree. I can see the potential usecase and I also see the downside of handling this outside the module. Adding separate options for the secrets is still the way to go, but it doesn't nee to block this option necessarily.

Now for the implementation:
When testing the module an assertion gets raised. As `configFile` has a default, originating from `serverConfig`. So when `serverConfig` is used `configFile` will also be set. Maybe allowing a `null` for `configFile`, and settings this as the default, is a way to work around this? It will impact the conditions a bit, but should still be manageable.
