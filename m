From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Samba4 missing python cryptography
Date: Mon, 01 Jun 2026 07:13:19 +0000
Message-ID: <526619.r4399089089@nixpkgs.nixlore.dev>
In-Reply-To: <526619@nixpkgs.nixlore.dev>
References: <526619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526619#pullrequestreview-4399089089
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand, these `samba-tool` & `samba` executables are not present neither in your branch nor in `master`. I just spend 15 minutes trying to figure it out. Not to mention:

```
nix build -Lf. samba.passthru.tests.{samba,sambatool}Version
```

fails:

```
samba> /nix/store/li5r5xpxsgvbmr3rkpv1fs221jjkxwsd-samba-4.23.8/bin/samba-tool --version returned a non-zero exit code.
samba> /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 1: {{storeDir}}/bin/samba-tool: No such file or directory
error: Cannot build '/nix/store/24yrirqi72krbclqajlh02gd0mkmyqdc-samba-4.23.8-test-version.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/szbqv5a74c7rrw8m1cj2pqpa088lvnsg-samba-4.23.8-test-version
       Last 2 log lines:
       > /nix/store/li5r5xpxsgvbmr3rkpv1fs221jjkxwsd-samba-4.23.8/bin/samba-tool --version returned a non-zero exit code.
       > /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 1: {{storeDir}}/bin/samba-tool: No such file or directory
       For full logs, run:
         nix log /nix/store/24yrirqi72krbclqajlh02gd0mkmyqdc-samba-4.23.8-test-version.drv
```

Please make sure your PRs are actually working before requesting review from a maintainer.
