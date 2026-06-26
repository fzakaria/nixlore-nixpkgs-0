From: "L0L1P0P1" <L0L1P0P1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ab-download-manager: init at 1.8.7
Date: Fri, 26 Jun 2026 23:14:04 +0000
Message-ID: <510871.c4814029961@nixpkgs.nixlore.dev>
In-Reply-To: <510871@nixpkgs.nixlore.dev>
References: <510871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510871#issuecomment-4814029961
X-GitHub-Login: L0L1P0P1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey. Tested this out. It currently fails in a strict offline Nix sandbox because `com.github.ben-manes.versions` and `git-version-plugin` try to hit the live GitHub API / local Git tree during the configuration phase.

Managed to get past the sandbox prep locally by stubbing out the plugins in `postPatch`, but it hits a cascading `buildSrc` resolution wall on Gradle 9. Looks like upstream will either need to lazy-load those plugins, or this derivation will need a Fixed-Output Derivation wrapper for the Gradle cache. Leaving my nixpkgs-review logs below.
