From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsignal-jni: move env variables into env
Date: Thu, 20 Aug 2026 22:13:47 +0000
Message-ID: <554442.c5362637185@nixpkgs.nixlore.dev>
In-Reply-To: <554442@nixpkgs.nixlore.dev>
References: <554442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554442#issuecomment-5362637185
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, "hidden" is maybe a bit too strong; it's not a top-level derivation but at least it's reachable through named attributes. I like it a lot more than derivations that only live in a let binding, e.g. something like

```
let
  foo = mkDerivation { ... };
in
  bar = mkDerivation {
    nativeBuildInputs = [ foo ];
    ...
  };
```

or the `signal-cli` package if `libsignal-jni` had only been referenced in the stringified way in the `installPhase`, without also being included in the `passthru`.
