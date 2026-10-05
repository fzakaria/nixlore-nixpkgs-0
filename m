From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Mon, 05 Oct 2026 12:33:49 +0000
Message-ID: <569784.c5994531764@nixpkgs.nixlore.dev>
In-Reply-To: <569784@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#issuecomment-5994531764
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- A simple `rm -rf headroom` is not enough as it breaks test collection, plus breaks the remaining selected tests
- A more targeted `rm headroom/__init__.py` is almost working, but four tests are still failing as they seem to expect the source tree

I'll try to do a more targeted `unzip`, selectively unloading only the native extension into the source tree instead of unzipping the whole wheel.
