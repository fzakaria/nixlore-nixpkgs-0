From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lima: 1.2.2 -> 2.0.3
Date: Wed, 19 Nov 2025 10:28:02 +0000
Message-ID: <461178.c3551957460@nixpkgs.nixlore.dev>
In-Reply-To: <461178@nixpkgs.nixlore.dev>
References: <461178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461178#issuecomment-3551957460
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**NOTE:**

Lima's guest agents should be statically linked, but the nixos-unstable build of `native-guestagent` results in a dynamically linked binary.
Because of this, `limactl start default` fails to enable Lima features, and this warning appears:

```
WARN[0046] [hostagent] guest agent events closed unexpectedly  error="rpc error: code = Unavailable desc = connection error: desc = \"transport: Error while dialing: dial unix /home/uname/.lima/default/ga.sock: connect: no such file or directory\""
```

When I switched the `buildGoModule` locally to the old version of [nixos-25.05](https://github.com/NixOS/nixpkgs/tree/3acb677ea67d4c6218f33de0db0955f116b7588c), the problem seemed to be fixed. I think this issue may be related to: https://github.com/NixOS/nixpkgs/issues/456953
