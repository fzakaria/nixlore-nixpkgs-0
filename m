From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luarocks-packages-updater: reject invalid output and report failed updates
Date: Sat, 17 Oct 2026 17:23:44 +0000
Message-ID: <574856.c6237536755@nixpkgs.nixlore.dev>
In-Reply-To: <574856@nixpkgs.nixlore.dev>
References: <574856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574856#issuecomment-6237536755
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so this will fail batch updates when one update fails while previously updater would just go on ? might make things harder for occasional contributors.

It still goes on. Every package is attempted, successful updates are committed (or written with --no-commit), and a package that fails keeps its previous expression. The only change is that the run now exits 1 at the end and lists what failed, so a partial update doesn't look like a clean one. Scripts and contributors can still use whatever succeeded.
