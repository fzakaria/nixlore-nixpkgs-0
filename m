From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/vm: fix unpopulated `debsGrouped` after structuredAttrs refactor
Date: Wed, 20 May 2026 18:44:03 +0000
Message-ID: <522322.c4501557568@nixpkgs.nixlore.dev>
In-Reply-To: <522322@nixpkgs.nixlore.dev>
References: <522322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522322#issuecomment-4501557568
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yes, that makes sense - I tried to be smart  but I forgot it wouldn't be exported at all on the bash side as a nested array... and the test still passed unlike when the first loop failed.

To avoid pulling in `jq`, we could also expand one layer of the array on the nix side by something like `debsGrouped=(${map (g: concatMapStringsSep " " escapeShellArg g) debs})`? Which is also a bit ugly in its own way...
