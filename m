From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: fix 'latest' where SDK level is not an int
Date: Wed, 17 Dec 2025 19:20:46 +0000
Message-ID: <470569.c3666811995@nixpkgs.nixlore.dev>
In-Reply-To: <470569@nixpkgs.nixlore.dev>
References: <470569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470569#issuecomment-3666811995
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, considering that some platform versions are not valid version identifiers, like `36x`, do we really want to map `36` to `36.1`?

To me, it makes more sense to map `platformVersions = ["36"]` to android-36, map `platformVersions = ["36x"]` to `android-36-ext18`, and map `platformVersions = ["36.1"]` to `android-36.1`... Then `latest` maps to android-36.1, no?
