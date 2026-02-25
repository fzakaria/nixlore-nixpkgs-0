From: "3541" <3541@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_9: init at 9.0.1
Date: Wed, 25 Feb 2026 10:31:39 +0000
Message-ID: <476183.c3958297417@nixpkgs.nixlore.dev>
In-Reply-To: <476183@nixpkgs.nixlore.dev>
References: <476183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476183#issuecomment-3958297417
X-GitHub-Login: 3541
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got a local fix which makes it buildable with sandboxing enabled on my mac. Still regenerating all the example FOD hashes. Will try to push a patch tomorrow once that's done.

The primary thing that needed fixing (on top of the `generate_system_module_map` issue you already mentioned) is to patch out the use of `universal_binary()` in GRPC, which causes it to go looking for a cross-compiler that can only be found in `apple_support`.
