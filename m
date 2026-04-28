From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs-lib/formats: reimplement toml.generate with Rust
Date: Tue, 28 Apr 2026 15:27:07 +0000
Message-ID: <513796.c4336712008@nixpkgs.nixlore.dev>
In-Reply-To: <513796@nixpkgs.nixlore.dev>
References: <513796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513796#issuecomment-4336712008
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks nice and simple but the code should not be bundled inside Nixpkgs. I would suggest making a proper project.

I personally disagree. The use case is pretty specific to nixpkgs, and there are existing examples like `formats.hocon` and `formats.libconfig` that serve a similar purpose.

> Did you measure runtime performance as well?

ran the same command as the one in #512319, looks like it performs somewhere between yj/go-toml and remarshal

```
            cpuTime  nrFunctionCalls   nrThunks
 rust impl   0.522s        329,022      669,902
 go-toml     0.305s        159,022      287,805
```

The decrease in eval speed is probably due to `importCargoLock`, if using `cargoHash` would be preferred please let me know
