From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreoffice-stable: 26.2.5.2 -> 26.8.0.3
Date: Sun, 20 Sep 2026 05:11:51 +0000
Message-ID: <562239.c5747801556@nixpkgs.nixlore.dev>
In-Reply-To: <562239@nixpkgs.nixlore.dev>
References: <562239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562239#issuecomment-5747801556
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears all the tests in `sw/qa/extras/uiwriter/uiwriter4.cxx` disabled by `skip-broken-tests-stable.patch` are not the root cause of the issue. It seems that `testTdf98446_switch_to_single_page_on_hide_whitespace` in that same file is actually polluting all the other unit tests' environment. Not sure why it only occurs on aarch64, but if you instead add a return at the top of just that one test, all the others pass.

Linking another report I found while searching for this: https://github.com/NixOS/nixpkgs/issues/564963
