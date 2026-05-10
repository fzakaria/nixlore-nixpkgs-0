From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_qcm_1.1.2_=E2=86=92_1.3.1?=
Date: Sun, 10 May 2026 00:37:18 +0000
Message-ID: <464719.c4414058586@nixpkgs.nixlore.dev>
In-Reply-To: <464719@nixpkgs.nixlore.dev>
References: <464719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464719#issuecomment-4414058586
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent some time today looking into this. If you look at the source repo the maintainer made some major improvements to dependency handling this week. With some fiddling I can get it to work with very light patching.

However, after getting into the build stage, the real issue surfaces. Our failure to provide a working `clang` with correct modules support is one part. The other part is that the entire C++ modules usage is written in an ill-formed way. I've found two major issues so far: a) P2615 meaningful exports violations and b) exporting TU local entities. The former one is minor and easily patchable (though tedious). The latter one is hard because it is caused by the code exporting many asio/qt classes in modules which I suppose isn't really supported. The only reason it may compile under certain clang versions AFAICT is that the diagnosis of these two issues isn't actually implemented in clang yet. So you can guess any variation in compiler/libc++ configuration may break or unbreak parts of the code.

This major issue, combined with the peculiar way of handling dependencies in this project (I even spotted duplicated code between its sub-repos, oh my...), I think the only realistic way to get it working again in nix is either a) waiting for C++ modules support to mature in compilers and in nix, that will likely take years, or b) persuading the maintainer to switch to nix, so that will force they to maintain the package for us 😂. Before either happens, I'd propose to drop or mark broken this package.
