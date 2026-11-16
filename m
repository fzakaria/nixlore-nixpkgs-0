From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroarch: preserve cores directory when closing content
Date: Mon, 16 Nov 2026 00:31:28 +0000
Message-ID: <588627.r5913765865@nixpkgs.nixlore.dev>
In-Reply-To: <588627@nixpkgs.nixlore.dev>
References: <588627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588627#pullrequestreview-5913765865
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM! I tested as many cases as I could on NixOS (x86_64-linux): installing, adding and removing cores, loading content and closing it. Everything I tried works as expected with this fix.

It also fixes other problems I saw on master when the config pointed at a stale cores directory: Load Core wouldn't open after closing content, and the GET_STATUS network command crashed RetroArch. The new test also catches the regression: it fails on master and passes with this PR.

Tested manually and with Claude Opus 5.5, running nixpkgs-review-gha on all platforms and results should be posted soon.

Reviewed-by: iedame <iedame@users.noreply.github.com>
