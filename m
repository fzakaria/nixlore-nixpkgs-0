From: "LashaKamadadze" <LashaKamadadze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avro-cpp: 1.12.0 -> 1.12.2
Date: Fri, 06 Nov 2026 14:17:02 +0000
Message-ID: <578484.c6686945897@nixpkgs.nixlore.dev>
In-Reply-To: <578484@nixpkgs.nixlore.dev>
References: <578484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578484#issuecomment-6686945897
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey, i was working on the same bump and found this PR, so i'd rather help here than open a duplicate. tested it with a small cmake project that only has avro-cpp in buildInputs, and hit two things:

- `find_package(avro-cpp)` fails with `Could NOT find ZLIB`. the installed cmake config looks for zlib, so it needs to be in propagatedBuildInputs instead of nativeBuildInputs
- with that fixed, Exception.hh doesn't compile: `'format' is not a member of 'fmt'`. it includes fmt/core.h, which doesn't declare it in fmt 12, so it needs fmt/format.h

tests are also turned off here. i got them running by dropping boost's `system` component, 13/13 pass.

i have a branch with all of this if it's useful. happy to share the diff, or you can take whatever you want from it.
