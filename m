From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] erlang_26: 26.2.5.14 -> 26.2.5.15, erlang_27: 27.3.4.2 -> 27.3.4.3, erlang_28: 28.0.2 -> 28.0.3
Date: Thu, 11 Sep 2025 14:04:37 +0000
Message-ID: <441829.c3280933356@nixpkgs.nixlore.dev>
In-Reply-To: <441829@nixpkgs.nixlore.dev>
References: <441829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441829#issuecomment-3280933356
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These OTP 28 failures are also failing on main. We'll need to figure them out before moving the default beam to 28. Looking at elvis for example, it appears that 28 is now trying to install these rebar plugins: https://github.com/inaka/elvis/blob/5c84f08336c91d05a12e8569c071cc9cceae7e60/rebar.config#L29-L33 but these are not in the lock file and thus not being made available.
