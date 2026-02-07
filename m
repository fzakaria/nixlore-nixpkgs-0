From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] qt5: facelift
Date: Sat, 07 Feb 2026 19:35:50 +0000
Message-ID: <487372.c3865154263@nixpkgs.nixlore.dev>
In-Reply-To: <487372@nixpkgs.nixlore.dev>
References: <487372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487372#issuecomment-3865154263
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eryngion well done for all the work! I have a few comments regarding the commit messages. I'd personally apply the following rebase on the commit log:

```gitrebase
pick 051cefa0bfa0 qt5: simplify package functions' definitions and calls
break
# TODO: Check the hash doesn't change
pick f4423ca7f70f qt5.qtbase: remove the unused withQttranslation parameter
break
# TODO: Check the hash doesn't change
pick 636a2757a8c4 qt5.qtbase: remove broken QMAKEMODULES code
pick 3bfdd7d08f77 qt5.qtbase: fix mysql support for cross builds
pick f97b09838819 qt5.qtbase: strictDeps works without mysql in nativeBuildInputs
break
# commit: qt5.qtdeclarative: remove unused qtsvg dependency (split the next commit to 2 separate commits)
reword a3868fe309ef qt5.qtdeclarative: fix building with gcc15 and remove unused qtsvg dependency
pick 7c4d33567998 qt5.qtwebkit: fix build and use hyphen and woff2 from pkgs
pick ed823ab51e4c Revert "qt5.qtwebengine: Pin to GCC 14"
squash a258d0b6f167 qt5.qtwebengine: fix building with gcc 15, use more system librares, and propagate less of them
pick e04ba2746ca8 qt5.qmake: make it usable again for packages that pass file names in qmakeFlags
```

I also have a question: How come `qt5.qtdeclarative` builds fine now, with GCC 15 on branch `master`?
