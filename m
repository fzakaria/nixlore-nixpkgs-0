From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octavePackages.{buildOctavePackage: allow specifying inputs for package tests, image: fix tests}
Date: Thu, 26 Feb 2026 04:22:23 +0000
Message-ID: <494226.c3963879211@nixpkgs.nixlore.dev>
In-Reply-To: <494226@nixpkgs.nixlore.dev>
References: <494226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494226#issuecomment-3963879211
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran all of the packages in Octave with this new `passthru.test` and here are the outcomes:
```
control  # Math is not quite right in Octave? Not OpenGL tough.
database # No DB to connect to (`__pq_connect__` failed)
geometry # joinPolygons called with wrong number of args
image    # Spurious failure?
msh      # Invalid stream number -1 on fprintf and syntax error
ncarray  # nccreate function not implemented in Octave yet
stk      # Tolerance issues and duplicated rows
symbolic # Some empty equality check fails
```

There were no more OpenGL errors, so it looks like it is fixed for now?

All of the errors seem like either errors in the package or in Octave itself.
