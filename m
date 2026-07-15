From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glslviewer: fix audio device handling
Date: Wed, 15 Jul 2026 23:36:08 +0000
Message-ID: <541951.c4986303511@nixpkgs.nixlore.dev>
In-Reply-To: <541951@nixpkgs.nixlore.dev>
References: <541951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541951#issuecomment-4986303511
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reading just the patch, i would assume this is in the deconstructor, but no, this is in the init routine, after it have already been memory allocated O.o

https://github.com/patriciogonzalezvivo/vera/commit/79078eb25d6a4a3e0d08ecd393c5260525785078 is the culprit, where a `= nullptr` was moved from the class definition in a header to the initialization routine, but placed erroneously.
