From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.numpy: SIGILL without SSE4.2
Date: Sun, 08 Mar 2026 19:55:28 +0000
Message-ID: <496822.c4019870852@nixpkgs.nixlore.dev>
In-Reply-To: <496822@nixpkgs.nixlore.dev>
References: <496822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496822#issuecomment-4019870852
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey and thanks for ccing me. I tested the following on branch `master`:

```
nix shell --impure --expr '
  with import ./. {};
  python3.withPackages(ps: [
    ps.numpy
  ])
' --command python -c '
import numpy as np
a = np.array([1.0, 2.0])
b = np.array([3.0, 4.0])
c = a + b
print(c)
'
```

And it didn't fail for me. I think the OP should file a bug report upstream, and please cc me to there.
