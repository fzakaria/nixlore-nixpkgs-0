From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Wed, 02 Sep 2026 12:00:15 +0000
Message-ID: <557896.c5509179745@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#issuecomment-5509179745
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@booxter I believe I’ve addressed all of your feedback. Thank you!

> I was building this series (ported to `staging-next` - though probably it didn't help with the rebuilds... anyway) for darwin and the build failed as: (`nix log /nix/store/g04ff4vws0vfhayf7ng27rqw4fkxl0hh-swiftc-6.2.4.drv`)
> 
> ```
> installPhase completed in 8 minutes 18 seconds
> Running phase: fixupPhase
> @nix {"action":"setPhase","phase":"fixupPhase"}
> [...]
> '../include/swift/RemoteInspection/RuntimeHeaders/llvm/Support/MemoryBuffer.h' -> '/nix/store/36kvgbcq154qsv6r8xqlg12m0pnvykg1-swiftc-6.2.4-static/include/swift/RemoteInspection/RuntimeHeaders/llvm/Support/MemoryBuffer.h'
> '../include/swift/RemoteInspection/RuntimeHeaders/llvm/Support/FileOutputBuffer.h' -> '/nix/store/36kvgbcq154qsv6r8xqlg12m0pnvykg1-swiftc-6.2.4-static/include/swift/RemoteInspection/RuntimeHeaders/llvm/Support/FileOutputBuffer.h'
> '../include/swift/RemoteInspection/RuntimeHeaders/llvm-c/Error.h' -> '/nix/store/36kvgbcq154qsv6r8xqlg12m0pnvykg1-swiftc-6.2.4-static/include/swift/RemoteInspection/RuntimeHeaders/llvm-c/Error.h'
> '../include/swift/RemoteInspection/RuntimeHeaders/llvm-c/ExternC.h' -> '/nix/store/36kvgbcq154qsv6r8xqlg12m0pnvykg1-swiftc-6.2.4-static/include/swift/RemoteInspection/RuntimeHeaders/llvm-c/ExternC.h'
> '../include/swift/RemoteInspection/RuntimeHeaders/llvm-c/Types.h' -> '/nix/store/36kvgbcq154qsv6r8xqlg12m0pnvykg1-swiftc-6.2.4-static/include/swift/RemoteInspection/RuntimeHeaders/llvm-c/Types.h'
> '../include/swift/RemoteInspection/RuntimeHeaders/llvm-c/DataTypes.h' -> '/nix/store/36kvgbcq154qsv6r8xqlg12m0pnvykg1-swiftc-6.2.4-static/include/swift/RemoteInspection/RuntimeHeaders/llvm-c/DataTypes.h'
> '../include/swift/Markup/SimpleFields.def' -> '/nix/store/36kvgbcq154qsv6r8xqlg12m0pnvykg1-swiftc-6.2.4-static/include/swift/Markup/SimpleFields.def'
> '../include/swift/Markup/SourceLoc.h' -> '/nix/store/36kvgbcq154qsv6r8xqlg12m0pnvykg1-swiftc-6.2.4-static/include/swift/Markup/SourceLoc.h'
> '../include/swift/Markup/Markup.h' -> '/nix/store/36kvgbcq154qsv6r8xqlg12m0pnvykg1-swiftc-6.2.4-static/include/swift/Markup/Markup.h'
> '../include/swift/Markup/LineList.h' -> '/nix/store/36kvgbcq154qsv6r8xqlg12m0pnvykg1-swiftc-6.2.4-static/include/swift/Markup/LineList.h'
> '../include/swift/Markup/XMLUtils.h' -> '/nix/store/36kvgbcq154qsv6r8xqlg12m0pnvykg1-swiftc-6.2.4-static/include/swift/Markup/XMLUtils.h'
> '../include/swift/Markup/AST.h' -> '/nix/store/36kvgbcq154qsv6r8xqlg12m0pnvykg1-swiftc-6.2.4-static/include/swift/Markup/AST.h'
> '../include/swift/Markup/ASTNodes.def' -> '/nix/store/36kvgbcq154qsv6r8xqlg12m0pnvykg1-swiftc-6.2.4-static/include/swift/Markup/ASTNodes.def'
> '../include/swift/RemoteAST/RemoteAST.h' -> '/nix/store/36kvgbcq154qsv6r8xqlg12m0pnvykg1-swiftc-6.2.4-static/include/swift/RemoteAST/RemoteAST.h'
> mkdir: cannot create directory '/nix/store/36kvgbcq154qsv6r8xqlg12m0pnvykg1-swiftc-6.2.4-static/include/swift/Bridging': File exists
> ```
> 
> Not sure what it means.

Is your store case-sensitive or case-insensitive? Mine is case-sensitive, I see the following when I check the contents of `swift^static`.

```
include/swift/bridging
include/swift/Bridging
```

I’m already using `mkdir -p`, so I don’t know why this is failing. I’ve tried changing how I copy the file to specify the full target path with name (instead of just the directory name), but I’m not really able to test it.
