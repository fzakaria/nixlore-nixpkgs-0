From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: fix build on aarch64-darwin
Date: Wed, 15 Jul 2026 17:30:17 +0000
Message-ID: <541557.c4983500666@nixpkgs.nixlore.dev>
In-Reply-To: <541557@nixpkgs.nixlore.dev>
References: <541557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541557#issuecomment-4983500666
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, that never became apparent with the Verible CI, but then again, that uses some somewhat old image for the Mac (other than that the CI compiles with gcc and clang to rule out such things).

Verible switches on the layering check and so does abseil-cpp. It is possible to disable it by target, but given that this is a system header, it should not layering-check complain. I'll put it on my todo-list to see if I can re-create it in a way so that I can report that to the abseil folks.
