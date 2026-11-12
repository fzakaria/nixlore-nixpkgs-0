From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] burpsuite: package overhaul, modernization
Date: Thu, 12 Nov 2026 17:17:25 +0000
Message-ID: <586838.c6830669320@nixpkgs.nixlore.dev>
In-Reply-To: <586838@nixpkgs.nixlore.dev>
References: <586838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586838#issuecomment-6830669320
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there, thanks for your review!
Apparently the problem was in the way that nix determines runtime Dependencies, which is explained here:
https://nixos.org/guides/nix-pills/09-automatic-runtime-dependencies.html

I fixed the issue by adding the `-0` flag to the zip command so that the chromium storepath isn't compressed by zip and can be found by nix.

I never encountered the issue because I never cleaned my nix store, oops ^^

I also ran the following to confirm that it works now:
```
nix-store -q --references /nix/store/j6frq0rab4i2lrzr8c6yjyd75yanm202-burpsuite-2026.10.1/bin/burpsuite

/nix/store/fsd4vbp9zjd9iaicq2fb9lpc1h5j973y-glibc-2.42-100
/nix/store/dqj57l1prad38vjrad4bs9d977i4q5zm-gcc-15.3.0-lib
/nix/store/jnyfsf2mp08d1xyz2m72ic2vz2kcx0sd-bash-5.3p9
/nix/store/js1fbcm7ylv92nrjcn32ahmn3786460a-chromium-155.0.8059.84
/nix/store/x92dxglx7ziz2sc3wfvcyl6v2n34w4c4-openjdk-21.0.12.1+1
/nix/store/j6frq0rab4i2lrzr8c6yjyd75yanm202-burpsuite-2026.10.1
```
