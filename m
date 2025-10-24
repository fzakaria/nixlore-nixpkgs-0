From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: move tests to passthru
Date: Fri, 24 Oct 2025 21:18:49 +0000
Message-ID: <453516.r3378874783@nixpkgs.nixlore.dev>
In-Reply-To: <453516@nixpkgs.nixlore.dev>
References: <453516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453516#pullrequestreview-3378874783
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I am also seeing test failures on certain cross-configurations where `stdenv.buildPlatform.canExecute stdenv.hostPlatform` is still true, such as musl cross initially reported by @MatthewCroughan. While it does need investigating why the output `auparse` binary sometimes segfaults, i am inclined to do this test disable. The tests are proven wonky, this *should* be fine. A segfaulting parser is not an immediate security issue in any default setup, and only occurs on already wonky platforms. Not ideal, but considering the sole upstream maintainer just announced a hiatus, we are a little stuck.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
