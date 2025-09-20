From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 140.0.7339.127 -> 140.0.7339.185
Date: Sat, 20 Sep 2025 18:11:50 +0000
Message-ID: <443869.c3315149273@nixpkgs.nixlore.dev>
In-Reply-To: <443869@nixpkgs.nixlore.dev>
References: <443869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443869#issuecomment-3315149273
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says that 89db1dc79394db1b8e0f49dbfac5e9ad143ee2d2 `chromium,chromedriver: 140.0.7339.127 -> 140.0.7339.185` broke all hardware acceleration for me in `chromium` in a `sway` session. Before the commit chrome://gpu/ reported working OpenGL and Vulkan. After the change nothing gets accelerated. Most sites are very sluggy to scroll and some even have visual artifacts.

Reverting 89db1dc79394db1b8e0f49dbfac5e9ad143ee2d2 locally fixes the issue.
