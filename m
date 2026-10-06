From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quartus-prime-lite: switch to `src = requireFile`
Date: Tue, 06 Oct 2026 07:41:58 +0000
Message-ID: <570140.c6011717013@nixpkgs.nixlore.dev>
In-Reply-To: <570140@nixpkgs.nixlore.dev>
References: <570140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570140#issuecomment-6011717013
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (When this will be merged) What steps do I need to perform to supply the required file? Is it possible to include a short instruction in the package for how it should be done? That would really help, thank you :)

The Nixpkgs function `requireFile`, is supposed to instruct you. For me, now after a `nix-collect-garbage`, I get with this PR the following when I `nix build -Lf. quartus-prime-lite`:

```
Quartus-lite> Unfortunately, we cannot download file Quartus-lite-25.1std.0.1129-linux.tar automatically.
Quartus-lite> Please go to https://downloads.intel.com/akdlm/software/acdsinst/25.1std/1129/ib_tar/Quartus-lite-25.1std.0.1129-linux.tar to download it yourself, and add it to the Nix store
Quartus-lite> using either
Quartus-lite>   nix-store --add-fixed sha256 Quartus-lite-25.1std.0.1129-linux.tar
Quartus-lite> or
Quartus-lite>   nix-prefetch-url --type sha256 file:///path/to/Quartus-lite-25.1std.0.1129-linux.tar
```
