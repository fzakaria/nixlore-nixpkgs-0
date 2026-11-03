From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: avoid redundant bothHave closure and opt.options
Date: Tue, 03 Nov 2026 16:00:24 +0000
Message-ID: <582387.c6608767563@nixpkgs.nixlore.dev>
In-Reply-To: <582387@nixpkgs.nixlore.dev>
References: <582387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582387#issuecomment-6608767563
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How could I forget `specialArgs`! The above wouldn't support those unless we also add the proxy objects to bring them back. One such proxy object per submodule seems cheap. (They wouldn't be very expensive, I assume, but might as well as far as this use case is concerned)

Short of doing that, it might be a reasonable concession to require `{ arg }: ` for retrieving `specialArgs.arg` and/or `_module.args.arg`. Also having `_module.specialArgs` helps.
It's just not the 1:1 translation one might hope for.
