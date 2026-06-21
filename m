From: "3j14" <3j14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitfourchette: init at 1.11.0
Date: Sun, 21 Jun 2026 20:44:04 +0000
Message-ID: <533880.c4763236451@nixpkgs.nixlore.dev>
In-Reply-To: <533880@nixpkgs.nixlore.dev>
References: <533880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533880#issuecomment-4763236451
X-GitHub-Login: 3j14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @applePrincess and @MiniHarinn for your review! I implemented your suggestions. As the failing tests and the `|| true` was bothering me, I investigated a bit more.

It turned out that some tests used inline shebangs which I now added to the `postPatch` part.

Additionally, `qtsvg` was missing as a runtime dependency for the tests. The final executable did not have the problem, as `pyqt6` includes `qtsvg` in its `propagatedBuildInputs`. I now added it to the `buildInputs` as it is a hard runtime dependency. Does that make sense?
