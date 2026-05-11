From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: fix voice mode missing library
Date: Mon, 11 May 2026 09:28:51 +0000
Message-ID: <518968.c4419274871@nixpkgs.nixlore.dev>
In-Reply-To: <518968@nixpkgs.nixlore.dev>
References: <518968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518968#issuecomment-4419274871
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @kashw2 I saw your issue and tried a different fix in https://github.com/NixOS/nixpkgs/pull/518983

Instead of relying on the runtime environment, exposing `alsa-lib` via `LD_LIBRARY_PATH` makes native module load and the fallback to `alsa-utils` or `sox` unecessary.

The fix seems to only be necessary on linux, so I added a guard as well.

Could you try it out and check if it works for you?
