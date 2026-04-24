From: "ern775" <ern775@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solidtime-desktop: fix build
Date: Fri, 24 Apr 2026 13:51:18 +0000
Message-ID: <512338.c4313699707@nixpkgs.nixlore.dev>
In-Reply-To: <512338@nixpkgs.nixlore.dev>
References: <512338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512338#issuecomment-4313699707
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't try this since it asks me for a login when opening the app, but I think this might be a simple dependency issue.

The error `util.isError is not a function` tells me this might be an old node module using deprecated code. And since this is linux specific (usocket is a submodule of dbus-next), upstream might not have realised.

You can try overriding the `usocket` module to a newer version and see if it works. I did this myself but couldn't test it as I said.
(You will need to redo the npm install that I mentioned in my last comment)
