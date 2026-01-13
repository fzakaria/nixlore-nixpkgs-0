From: "twz123" <twz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k0s: init at 1.35.2+k0s.0
Date: Tue, 13 Jan 2026 12:47:53 +0000
Message-ID: <479140.c3744173465@nixpkgs.nixlore.dev>
In-Reply-To: <479140@nixpkgs.nixlore.dev>
References: <479140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479140#issuecomment-3744173465
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not build it from source? It is just go or is there something complicated?

K0s embeds all the executables it depends on into its binary, and has everything statically linked, and, as @mrdev023 pointed out, uses Docker for pretty much everything. You _can_ compile k0s without Docker (and dynamically linked of course), but currently, the dependencies can't be built without it. Then you'd need to pull in those from nixpkgs, which brings its own set of of complexities.
