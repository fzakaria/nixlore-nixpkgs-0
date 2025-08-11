From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flameshot: 12.1.0-unstable-2025-05-04 -> 13.0.1
Date: Mon, 11 Aug 2025 14:34:23 +0000
Message-ID: <431307.c3175145345@nixpkgs.nixlore.dev>
In-Reply-To: <431307@nixpkgs.nixlore.dev>
References: <431307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431307#issuecomment-3175145345
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> no idea tbh, I'm not a Mac person

Neither haha, but it does look like to be the problem. Having looked at the PR that introduced this snippet (#234122), the author has stated:
> As for not building when `sandbox = true`, there doesn’t seem to be any fix for that. Qt links against the system CoreFoundation, which may need to access system ICU data. Unfortunately, there’s no way around that.

Which does indeed leave users with two options: either setting sandboxing to "relaxed" or turning it off altogether. To me, the simplest way to address this would be including a warning message for Darwin users that the package will fail to build using Qt5 libraries if they set `sandbox = true` in their config and leaving the rest as is, though it does sound like a crutch.
