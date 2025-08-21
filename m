From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs-macport: use a different hammer for the `CF_NOESCAPE` bug
Date: Thu, 21 Aug 2025 00:26:48 +0000
Message-ID: <435148.c3208536200@nixpkgs.nixlore.dev>
In-Reply-To: <435148@nixpkgs.nixlore.dev>
References: <435148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435148#issuecomment-3208536200
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was the result of a long investigation in https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1432808238 and https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1698365843. I believe that the `emacs-macport` code is semantically incorrect but that a commit that is reverted in Apple’s Clang but not the vanilla one we use, that takes advantage of the incorrect annotations, means that it doesn’t break when compiled with the Xcode toolchain. So the correct upstream fix would involve fixing C memory management type issues. It being reported upstream would be good, but I think not a blocker for this fix (which is required to drop EOL LLVMs), and I don’t think the hack is upstreamable.
