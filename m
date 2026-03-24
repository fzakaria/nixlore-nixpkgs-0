From: "sigboe" <sigboe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Build_failure:_winboat_=E2=80=94_Go_1.26.1_fails_to_cross-c?= =?utf-8?q?ompile_for_x86=5F64-w64-mingw32?=
Date: Tue, 24 Mar 2026 22:55:00 +0000
Message-ID: <503112.c4121945313@nixpkgs.nixlore.dev>
In-Reply-To: <503112@nixpkgs.nixlore.dev>
References: <503112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503112#issuecomment-4121945313
X-GitHub-Login: sigboe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `loadinternal: cannot find runtime/cgo` is a red herring, it also shows when it can compile successfully. 
This issue seams to have occured when go has been updated to 1.26, using 1.25 again seams to fix the problem.
Furthermore when successfully compiling guest server the main package depends on nodejs_24 which is dropped from nixpkgs.unstable, updating this to 25 works. And again another issue, the electron package is now updated to electron 41, which fails to compile, using electron_40 fixes this!
