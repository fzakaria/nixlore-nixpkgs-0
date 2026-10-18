From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 26.08 -> 26.09.3
Date: Sun, 18 Oct 2026 06:37:44 +0000
Message-ID: <573799.c6246638280@nixpkgs.nixlore.dev>
In-Reply-To: <573799@nixpkgs.nixlore.dev>
References: <573799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573799#issuecomment-6246638280
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > AI was used only to add a patch to fix the build for `ki`, which relied on now-removed APIs. Upstream hasn't received a release in nearly 3 years, so it's probably worth asking whether it's actually worth keeping around anymore?
> 
> While it is true that development for `ki` has stopped, it's important to me as I find it quite useful and I haven't found any other tools that do what it does. Also, it has a very small maintenance cost as it only broke a handful of times since its addition and patching it hasn't been difficult.

Apparently, exporting to `apkg` was broken as well since `anki.exporting` was removed alongside `anki.importing` in https://github.com/ankitects/anki/commit/d4fdbefcebeb4318e3732a450923cbf94c877362. This comment made me realize that I care enough about this tool to pick up upstream maintenance in [my own fork](https://github.com/eljamm/ki), which includes the fixes in this PR among others.

As such, I propose we switch to using this fork in https://github.com/NixOS/nixpkgs/pull/575506.
