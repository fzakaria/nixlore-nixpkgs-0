From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrpp: fix darwin build & server mode, add options, simplify
Date: Mon, 20 Oct 2025 20:26:28 +0000
Message-ID: <452963.c3423610194@nixpkgs.nixlore.dev>
In-Reply-To: <452963@nixpkgs.nixlore.dev>
References: <452963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452963#issuecomment-3423610194
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mmh, I'm also not able to reproduce it. What I observed is that the software crashes when it's not finding any module, which is consistent with the warning message you got (`[20/10/2025 17:18:53.000] [WARN] Module directory /home/rafael/.cache/nixpkgs-review/pr-452963-9/@prefix@/lib/sdrpp/plugins does not exist, not loading modules from directory`)

But apparently the software fixed the configuration afterwards all by itself? Also the path mentioned is weird. `@prefix@` should appear at the very beginning of the string only. At the moment it would be replaced with eg. `/home/rafael/.cache/nixpkgs-review/pr-452963-9//nix/store/.../lib/sdrpp/plugins`
