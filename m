From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/test-driver: handle QEMU not connecting on initial startup better
Date: Fri, 23 Oct 2026 10:27:15 +0000
Message-ID: <577715.c6362817993@nixpkgs.nixlore.dev>
In-Reply-To: <577715@nixpkgs.nixlore.dev>
References: <577715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577715#issuecomment-6362817993
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So `select.select` was somehow still getting stuck on that call for much longer than the specified timeout. I don't know why, but switching to `selectors` (which is newer, recommended, and uses epoll under the hood) seems to fix it, or at least get it to a point where I can't get it to lock up locally anymore.
