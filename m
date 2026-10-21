From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: fix build in darwin sandbox
Date: Wed, 21 Oct 2026 20:43:03 +0000
Message-ID: <576185.c6326118272@nixpkgs.nixlore.dev>
In-Reply-To: <576185@nixpkgs.nixlore.dev>
References: <576185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576185#issuecomment-6326118272
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Best of all worlds: just fix the problem. I previously ran `patchShebangs` in `postPatch` or in `fetchAttrs`, and although I frankly have no explanation as to why that didn't work and running it in `preBuild` does, it does fix the issue.

`fetchAttrs` isn't part of the build process. `postPatch` is used for source code edits before building (typically using `substituteInPlace` or `sed`).
