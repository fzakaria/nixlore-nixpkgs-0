From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: split desktop app into t3code-desktop and t3code-cli
Date: Tue, 25 Aug 2026 00:58:24 +0000
Message-ID: <555814.c5403565867@nixpkgs.nixlore.dev>
In-Reply-To: <555814@nixpkgs.nixlore.dev>
References: <555814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555814#issuecomment-5403565867
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up pushed on the same commit: `t3code` now builds `t3code-unwrapped` server-only by default (`enableDesktop ? true` on the unwrapped derivation; the desktop workspace is dropped from the monorepo build filters and install). `t3code-desktop` builds its own desktop-enabled copy, so it is unchanged in behavior. Rationale: headless `t3 serve --mode web` users shouldn't compile or store the desktop workspace at all. Verified on x86_64: server-only output is 205 MB / 136 closure paths / zero Electron references, and `t3 serve --mode web` serves the UI; `t3code-desktop` still builds with the desktop entry and Electron. aarch64 check running on a Pi 5.
