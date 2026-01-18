From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: move qmodule.pri to $dev too
Date: Sun, 18 Jan 2026 15:04:35 +0000
Message-ID: <481338.c3765386850@nixpkgs.nixlore.dev>
In-Reply-To: <481338@nixpkgs.nixlore.dev>
References: <481338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481338#issuecomment-3765386850
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does this actually achieve?

It avoids having `qt6.qtbase.out` depend on `pkg-config`, and makes only `qt6.qtbase.dev` depend on `pkg-config`. In a cross compilation context, the dependency of `qt6.qtbase.out` on `pkg-config` is very expensive, as the latter pulls build platform Bash and more.
