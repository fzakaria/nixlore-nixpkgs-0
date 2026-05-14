From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/bazarr: add settings option
Date: Thu, 14 May 2026 19:54:03 +0000
Message-ID: <519655.c4454226136@nixpkgs.nixlore.dev>
In-Reply-To: <519655@nixpkgs.nixlore.dev>
References: <519655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519655#issuecomment-4454226136
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@diogotcorreia thanks for the thorough review!

Yes, we should be able to handle secrets once I rework to use `INCLUDES_FOR_DYNACONF` instead of `DYNACONF_*` like I mentioned above. Two birds with one stone!

Good find on that link. It looks like that particular env-var (`SETTINGS_FILE_FOR_DYNACONF`) is for handling multiple primary config files, but that led me to finding `INCLUDES_FOR_DYNACONF`, which duplicates the layering mechanism exactly like we want.

For the secrets syntax specifically, I can pretty easily copy the immich logic exactly (note: it's `_secret`, not `_file`) using `lib.utils.genJqSecretsReplacement`. It basically looks like it's a util for abstracting exactly what you're talking about with loading credentials in a `preStart` script.

And I will go ahead and add you as a maintainer on the module/test and myself as a maintainer on the package alongside the other changes.
