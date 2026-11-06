From: "LashaKamadadze" <LashaKamadadze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avro-cpp: 1.12.0 -> 1.12.2
Date: Fri, 06 Nov 2026 14:57:05 +0000
Message-ID: <578484.c6687813607@nixpkgs.nixlore.dev>
In-Reply-To: <578484@nixpkgs.nixlore.dev>
References: <578484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578484#issuecomment-6687813607
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

good catch on `versionCheckProgram`, mainProgram already covers it, so drop that line. it slipped in from master.

for the comment, it's about the tarball on the apache mirror, not the github source. https://archive.apache.org/dist/avro/avro-1.12.2/cpp/avro-cpp-1.12.2.tar.gz has no cmake/ directory at all, which is why fetchFromGitHub is needed here, and it's also why the substituteInPlace works. the comment isn't clear about that though, so feel free to reword it or drop it:

    # the tarball on the apache mirrors has no cmake/ directory

everything else in the diff still applies.
