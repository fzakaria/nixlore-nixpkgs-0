From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdk{8,11,17,23,24}: always enable __structuredAttrs; cleanup
Date: Wed, 23 Jul 2025 13:34:59 +0000
Message-ID: <425773.c3108499080@nixpkgs.nixlore.dev>
In-Reply-To: <425773@nixpkgs.nixlore.dev>
References: <425773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425773#issuecomment-3108499080
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did the cleanup and left some comments explaining some of the weirder changes. Other than those, the cleanup consisted of:
- moving comments out of hooks to prevent rebuilds due to comments
- move inputs that are always used together
- use more common constructs (e.g `lib.optionals` vs `${if atLeast17 then "configurePlatforms" else null} = ...`)

Built all jdk derivations and everything seems to be okay.

EDIT: it's the first time I'm doing anything like this,.so I'm especially open to suggestions! Thanks!
