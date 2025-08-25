From: "mora-unie-youer" <mora-unie-youer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: All applications can't work with EGL since some update
Date: Mon, 25 Aug 2025 10:30:18 +0000
Message-ID: <436438.c3219709123@nixpkgs.nixlore.dev>
In-Reply-To: <436438@nixpkgs.nixlore.dev>
References: <436438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436438#issuecomment-3219709123
X-GitHub-Login: mora-unie-youer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I found this issue, which was the idea of the fix: https://gitlab.freedesktop.org/mesa/mesa/-/issues/13719

The problem in general was the usage of old wayland-client (1.23.1), while system was using (1.24.0). This issue was seen generally on packages I included as out-of-tree, or pinned on older version of nixpkgs (Floorp was one of them).

Now, I stopped using pinned Floorp, updated out-of-tree packages by following latest nixpkgs-unstable, instead of using provided one. And now I don't have this issue.

Unfortunately this solution breaks binary caches, but for now there's no other way to fix this.
