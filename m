From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildPython*`: Document arguments unable to reference directly from `finalAttrs`
Date: Mon, 05 Jan 2026 02:50:11 +0000
Message-ID: <477007.c3708762308@nixpkgs.nixlore.dev>
In-Reply-To: <477007@nixpkgs.nixlore.dev>
References: <477007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477007#issuecomment-3708762308
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`format` should be referenced as `finalAttrs.passthru.format`; the same for `pyproject`. I made the design decision in PR #376372 to avoid mass rebuilds and to avoid dealing with the interactions between `pyproject` and `format`.

I'm not sure if it was a wise decision, as they don't have context and changing them almost certainly rebuilds the package.

(Some other attributes like `build-system`, `dependencies` and `optional-dependencies` are placed in `passthru` for a reason. )
