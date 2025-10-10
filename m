From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake3: init at 3.31.7
Date: Fri, 10 Oct 2025 10:57:52 +0000
Message-ID: <450570.c3389362563@nixpkgs.nixlore.dev>
In-Reply-To: <450570@nixpkgs.nixlore.dev>
References: <450570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450570#issuecomment-3389362563
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear: The update to CMake 4 is not actually breaking. It's just that a lot of CMake files just pin too old CMake versions. So the vast majority of projects just *does not need CMake 3*. It's just a tiny change to change their compatibility policies correctly. This is not materially different from pinning packages to use older CMake versions - with one *big* difference:

Reintroducing CMake 3 and pinning it for packages will *push the whole additional work of getting rid of it to a single person*: The one person who is going to try to remove old, outdated CMake, when it is time. This person is highly likely one of these persons, who is working on staging stuff anyway, so it will just put even more work on these people.

Fix packages 1-by-1, once the package updates upstream, the replace/patch or whatever fails - the work is *distributed among all maintainers*.
