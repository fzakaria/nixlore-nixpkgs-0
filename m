From: "dnlzro" <dnlzro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffeine: sign app bundle with stable identifier for TCC persistence
Date: Wed, 05 Aug 2026 21:39:50 +0000
Message-ID: <545653.c5197695816@nixpkgs.nixlore.dev>
In-Reply-To: <545653@nixpkgs.nixlore.dev>
References: <545653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545653#issuecomment-5197695816
X-GitHub-Login: dnlzro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was curious about whether `rcodesign` actually makes Accessibility permissions survive across rebuilds. 

If I understand correctly, ad-hoc signatures use a `cdhash`-based `designated` requirement, which is based on the binary. So if the binary changes at all, then the `cdhash` will also change, and thus the requirement will no longer match.

I tested with a minimal app bundle (same `CFBundleIdentifier`, but the two Nix derivations produce different binaries) and `rcodesign sign`:

```bash
# build both and sign
nix build .#v1 && nix build .#v2
rcodesign sign result-v1/MyApp.app
rcodesign sign result-v2/MyApp.app

# check requirements
codesign -d -r- result-v1/MyApp.app | grep designated
# designated => cdhash H"ccdda725d8b5..."
codesign -d -r- result-v2/MyApp.app | grep designated
# designated => cdhash H"c14e16bb6887..."
```

So perhaps the `Info.plist`/resource sealing does fix the issue with relocation, but I think you might be overstating what this PR solves. If you can confirm that permissions persist across rebuilds *when the source code changes*, let me know. I might be missing something.

*See also: A relevant but possibly AI-sloppy [blog post](https://nick-liu.com/posts/tcc-cdhash-trap/).*
