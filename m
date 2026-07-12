From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: document when newer builtins become usable
Date: Sun, 12 Jul 2026 18:41:28 +0000
Message-ID: <537279.c4952321801@nixpkgs.nixlore.dev>
In-Reply-To: <537279@nixpkgs.nixlore.dev>
References: <537279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537279#issuecomment-4952321801
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A standalone lib is not gated by `minfeatures.nix` in any way

Honestly, the more I think about it, the more I think that this is a mistake. I'm struggling to reason in any coherent way about the policy of lib without having something at least as simple as a version check. Otherwise, must we polyfill even functions like `parseFlakeRef` (added in 2.18)? Unlike `pkgs`, there's no clear policy, which makes it impossible to document. It's obviously a good goal to have `lib` be wider supported than `pkgs`, so the checks don't necessarily need to be the same as `minfeatures.nix` as it evolves over time, but having at least some core builtin set feels like a necessity.
