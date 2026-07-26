From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Sun, 26 Jul 2026 19:22:22 +0000
Message-ID: <541813.c5085013993@nixpkgs.nixlore.dev>
In-Reply-To: <541813@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#issuecomment-5085013993
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tebriel I was able to build it successfully, just one remark from my review:
the Rust builder installs `${pname}.ndp`, resulting in `lyrics-plugin.ndp`, while upstream publishes `nd-lyrics.ndp` and documents `nd-lyrics` as the `LyricsPriority` identifier. Since Navidrome derives the plugin ID from the filename stem, was this rename intentional? Could the builder accept something like bundleName ? pname to preserve the upstream `nd-lyrics.ndp` name, or could the Nixpkgs-specific identifier be documented?
