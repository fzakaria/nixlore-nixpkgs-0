From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc4: init at 3.0.24-unstable-2026-10-07
Date: Tue, 29 Sep 2026 13:53:06 +0000
Message-ID: <558714.c5891707551@nixpkgs.nixlore.dev>
In-Reply-To: <558714@nixpkgs.nixlore.dev>
References: <558714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558714#issuecomment-5891707551
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the build failure our build of abseil is what's causing it, it is choking on VLC compiling with C++ 17 I fixed it by adding `CXXFLAGS = "-std=gnu++20";` to the `env { };` block to compile with C++ 20 instead I am running some history to see why but yes probably a recent bump came in.
