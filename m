From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bazel: bazel_6 -> bazel_7; bazel_6: drop
Date: Fri, 22 Aug 2025 17:21:43 +0000
Message-ID: <435096.c3215076520@nixpkgs.nixlore.dev>
In-Reply-To: <435096@nixpkgs.nixlore.dev>
References: <435096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435096#issuecomment-3215076520
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it is unfortunate. But the alternative would be that if there is a Bazel security issue that gets a fix that isn’t backported back to Bazel 6, we’d have to mark it with `knownVulnerabilities` on 25.05 and take it away from people retroactively. Ultimately, it’s not really sustainable for Nixpkgs to promise longer support windows than upstream maintainers do. Hopefully getting your EOL Bazel from an EOL Nixpkgs won’t be too bad a solution – you won’t get security updates to the libraries used by Bazel, but since it’s out of support anyway that should be more or less priced in to the risk calculation.

I’m not hugely opposed to keeping it for 25.11, but the fact that there’s only one package that can’t easily be bumped to Bazel 7 in Nixpkgs (edit: other than the source `jaxlib` build, which is behind upstream – which supported Bazel 7 even for the release we package – and not used by default) makes me think it’s likely not worth the effort (which I suppose Google agrees with).

Ironically the one straggler is `python3Packages.tensorflow-probability`, a Google‐maintained library. I talked with its maintainer @GaetanLepage and he said that marking it broken for now seems reasonable, so this is ready to review from my POV.
