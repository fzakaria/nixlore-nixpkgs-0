From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.beziers: fix pythonImportsCheck, use finalAttrs, tag
Date: Sat, 08 Aug 2026 23:19:53 +0000
Message-ID: <550631.c5228676867@nixpkgs.nixlore.dev>
In-Reply-To: <550631@nixpkgs.nixlore.dev>
References: <550631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550631#issuecomment-5228676867
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's only an issue if the package actually uses buildPythonPackage/Application, if it's mkDerivation the hook does need to be explicitly added (right? I just checked one package). And I've made PRs for `git grep -l pythonImportsCheckHook | xargs grep -l buildPython`, except for `ao3downloader`, which is broken - although I could blindly make the change anyway I guess.
