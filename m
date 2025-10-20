From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dtc: Clean-up and fix cross-builds
Date: Mon, 20 Oct 2025 20:01:58 +0000
Message-ID: <450055.r3357751875@nixpkgs.nixlore.dev>
In-Reply-To: <450055@nixpkgs.nixlore.dev>
References: <450055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450055#pullrequestreview-3357751875
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

check the shebang of `$out/bin/dtdiff`: it's `#! /bin/bash`.

it used to be the actual `bash` when natively compiled: `strictDeps = true;` probably regressed that. hopefully just need to add `bash` to `buildInputs`, or do an explicit substitution somewhere.

everything else LGTM though
