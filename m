From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preflight: init at 1.2.0
Date: Wed, 10 Jun 2026 23:15:15 +0000
Message-ID: <522441.c4675577298@nixpkgs.nixlore.dev>
In-Reply-To: <522441@nixpkgs.nixlore.dev>
References: <522441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522441#issuecomment-4675577298
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So after putting some log statements into `wrap-gapps-hook.sh` in https://github.com/NixOS/nixpkgs/commit/2213becdec1b98cd0a01252b5c27561512c67277 it seems like:
1. the hook is run first on the debug output, which does nothing because there is nothing to wrap
2. the hook is run again (presumably on the main output), which exits early because `wrapGAppsHookHasRun` has already been set

Trying to build again with `separateDebugInfo` disabled to see if that works.
All of the other `prusa-slicer` derivatives seem to work fine with this set though so I am not sure why this package is unique, nor do I really understand the issues with leaving this unset.
