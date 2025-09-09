From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.cc-wrapper.supported: update list of aliases
Date: Tue, 09 Sep 2025 15:54:18 +0000
Message-ID: <441108.c3271332720@nixpkgs.nixlore.dev>
In-Reply-To: <441108@nixpkgs.nixlore.dev>
References: <441108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441108#issuecomment-3271332720
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 4\. The script to delete old aliases works line‐by‐line and can break evaluation. It also goes by date, rather than release, even though commits don’t know when they’ll get merged and it really makes no sense to have a cut‐off that isn’t based on the release an alias was added.
> [...]
>     3. The removal script operates on the structured data and applies the process of “turn warnings into throws after one release”, “drop throws a release after they are added or become throws”.

Different ideas for these in #441492. Based on this PR, I would like to:
- Load the whole "latest drop" file in "warning or throw" mode, where renames are turned into warnings automatically.
- Load all other drop files in "only throw" mode, where renames are turned into throws, too.
- Only drop file-by-file.

Should make the whole script stuff considerably simpler - because we don't need any. Creating the next drop file and removing the old one can be part of the release process instead.
