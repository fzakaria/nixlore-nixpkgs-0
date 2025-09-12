From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.buildEnv: fix venv creation
Date: Fri, 12 Sep 2025 22:31:35 +0000
Message-ID: <442206.c3287009263@nixpkgs.nixlore.dev>
In-Reply-To: <442206@nixpkgs.nixlore.dev>
References: <442206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442206#issuecomment-3287009263
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qbisi. Ah, I see. It seems that the `netgen` binary doesn't just call `python` as a binary, it links against `libpythonX.Y.so`. I totally forgot about that use case. So yeah, it looks like we can't get rid of `sitecustomize.py`, because we need the "original" python to be able to "pick up" which `-env` it was started from instead of just relying on `sys.argv[0]` of `*-env/bin/python`. Oh, well.
