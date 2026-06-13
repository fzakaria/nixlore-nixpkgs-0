From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] telegram-desktop: 6.8.2 -> 6.9.3, _64gram: 1.2.2 -> 1.2.5
Date: Sat, 13 Jun 2026 13:56:46 +0000
Message-ID: <530553.c4698721999@nixpkgs.nixlore.dev>
In-Reply-To: <530553@nixpkgs.nixlore.dev>
References: <530553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530553#issuecomment-4698721999
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reverting [972f98b](https://github.com/NixOS/nixpkgs/commit/972f98b1b374b41b3bde77cae0db073627e02ce9) fixes tdesktop, but breaks 64gram...

Do you have a log? The fact that minizip-ng breaks tdesktop also means it wasn't actually used and tdesktop silently falled back to the bundled minizip which is removed in the new version. The right package from the -ng family should have been minizip-ng-compat... But generally the usual minizip should be preferred I believe, that's what upstream builds with... But v1.3.2 seem to be buggy in build system.

FWIW, you can also remove clang from deps as the bundled dispatch (which required clang) is no more too.
