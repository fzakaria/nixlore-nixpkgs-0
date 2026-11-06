From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: 1.3.2 -> 1.4
Date: Fri, 06 Nov 2026 15:17:15 +0000
Message-ID: <583641.c6688251247@nixpkgs.nixlore.dev>
In-Reply-To: <583641@nixpkgs.nixlore.dev>
References: <583641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583641#issuecomment-6688251247
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> deflateReset() now resets the gzip header set by deflateSetHeader(), as zlib.h has always said. Code relying on the header persisting must set it again.

FWIW this one feels the most runtime-ish but the CMake min version or some fallout from it feels like we're more likely to hit it. Our CMake is way newer than 3.15 in 26.05 regardless though. I wonder if we could grep all src somehow to see consumers of gzipSetHeader to estimate blast radius...
