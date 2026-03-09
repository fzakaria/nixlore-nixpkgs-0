From: "sebschmi" <sebschmi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.numpy: SIGILL without SSE4.2
Date: Mon, 09 Mar 2026 09:02:25 +0000
Message-ID: <496822.c4022205978@nixpkgs.nixlore.dev>
In-Reply-To: <496822@nixpkgs.nixlore.dev>
References: <496822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496822#issuecomment-4022205978
X-GitHub-Login: sebschmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will try rebuilding numpy!

I'm not proposing to change the flags for everyone, just add a branch to the numpy build such that it builds a different binary depending on the present CPU features on the local machine. So someone with a 2026 processor would get the fastest numpy experience, while someone like me with a 2010 processor would get a slower but compatible experience.

**Edit:** according to the docs I linked above, numpy already supports all processors with at least SSE4.2 in its default build. So only processors that don't have that would need a special case.
