From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add security.run0 module
Date: Thu, 18 Dec 2025 07:07:41 +0000
Message-ID: <468166.c3668710479@nixpkgs.nixlore.dev>
In-Reply-To: <468166@nixpkgs.nixlore.dev>
References: <468166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468166#issuecomment-3668710479
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really possible in a sane way. You'd need to inject `run0 --setenv=TERMINFO` for that, then make *that* run0 have a higher `meta.priority` than systemd. And that just sucks, it is overly fragile and messing with run0/systemd-run is dangerous. It is not *just* used in an interactive setting.
