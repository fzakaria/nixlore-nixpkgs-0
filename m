From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: reduce // merges, optimize ++ chains across hot paths
Date: Sun, 05 Apr 2026 08:52:28 +0000
Message-ID: <506793.c4188556898@nixpkgs.nixlore.dev>
In-Reply-To: <506793@nixpkgs.nixlore.dev>
References: <506793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506793#issuecomment-4188556898
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The one crucial thing that's missing here is wall time. Those stats don't necessarily translate into meaningful improvements and themselves skew the perf. All I'm seeing here is that the number of attrset updates goes down (which are specifically made to be fast when adding a small number of attributes to an existing attribute set) and a inconsequential memory usage drop. Summing stats for a chunk is also not a sound way of accumulating those numbers. The one actually meaningful number is forcing all drvPath values and that does pretty much nothing for the total memory usage.
