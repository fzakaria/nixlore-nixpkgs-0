From: "helgeu" <helgeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bicep
Date: Wed, 28 Oct 2026 14:32:46 +0000
Message-ID: <565350.c6471811762@nixpkgs.nixlore.dev>
In-Reply-To: <565350@nixpkgs.nixlore.dev>
References: <565350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565350#issuecomment-6471811762
X-GitHub-Login: helgeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Root cause on aarch64-darwin (bicep 0.47.16, current unstable):
1. `Grpc.Tools` 2.83.0 only ships an x86_64 macOS `protoc`, so without Rosetta the build fails with `MSB6003 ... Bad CPU type in executable`.
2. After that, `DeploymentRendererTests` fails on hosts whose region uses a comma decimal separator (`0,3s` vs `0.3s`).

Fix in #579953.

_AI disclosure: investigated and drafted with OpenCode (claude-opus-5.5), reviewed by me._
