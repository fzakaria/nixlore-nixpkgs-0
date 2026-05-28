From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pnpm_11: init at 11.1.0
Date: Thu, 28 May 2026 13:03:28 +0000
Message-ID: <505103.c4564225670@nixpkgs.nixlore.dev>
In-Reply-To: <505103@nixpkgs.nixlore.dev>
References: <505103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505103#issuecomment-4564225670
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR changes FOD hashes: I wrongly blamed https://github.com/NixOS/nixpkgs/pull/522703 for this first.

- b921adb840062bb5e0856e7e827a251bbd818127 : Commit on master before this PR
- 7d318dfe3b95f6ce5f97db40a3b2dee704d75227 : Last commit of this PR

```shell-session
$ git rev-parse HEAD
b921adb840062bb5e0856e7e827a251bbd818127

error: hash mismatch in fixed-output derivation '/nix/store/kq2pkw84l5idgrx24irx5imp3wllf966-54d60e2724662ada3759b90f1a67491b-pnpm-deps.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-LCAgh+9R0QpddkHP7cgigO2hB/JA3D3/HlqnryLT3U0=
            

$ git rev-parse HEAD
7d318dfe3b95f6ce5f97db40a3b2dee704d75227

error: hash mismatch in fixed-output derivation '/nix/store/1j1n982pnw985n37smjdxkqfvhp0ly10-54d60e2724662ada3759b90f1a67491b-pnpm-deps.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-sfl/yhkEJgRYgkKxeSIRNRyF7KKWtF5PTJ5r6MuTQq0=            
```


I think this is an architectural problem. FODs only invalidate if either `name` or `hash` attribute changes it's eval value.
It does not invalidate if the build-output changes. Any change in the build-script could change the output of an FOD.

Below is a technique i used in my own projects to add a hash of the input arguments that should invalidate the fod via its name, if they ever change. (I.e. a change in the build-script)

```nix
    fodAttrs = fodArgs // {
      pname = builtins.hashString "md5" (builtins.toJSON fodArgs); # Probably better used as a suffix
    };
```
