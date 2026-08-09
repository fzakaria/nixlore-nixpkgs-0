From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: typing-inspection
Date: Sun, 09 Aug 2026 21:31:09 +0000
Message-ID: <550910.c5233943265@nixpkgs.nixlore.dev>
In-Reply-To: <550910@nixpkgs.nixlore.dev>
References: <550910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550910#issuecomment-5233943265
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same thing we saw on `staging-next` a couple of days ago. A breaking change in the most recent set of Python patch releases that typing-inspection wasn't prepared for. The relevant CPython issue for introducing the change is https://github.com/python/cpython/issues/153896.

Our (temporary) solution was to disable the failing test: https://github.com/NixOS/nixpkgs/commit/9b55d5e439568000afa4752ea11db12f7933661e. Upstream issue is https://github.com/pydantic/typing-inspection/issues/55.
