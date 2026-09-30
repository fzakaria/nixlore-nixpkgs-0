From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbrr: init at 0.4.0
Date: Wed, 30 Sep 2026 00:11:25 +0000
Message-ID: <557438.r5348624878@nixpkgs.nixlore.dev>
In-Reply-To: <557438@nixpkgs.nixlore.dev>
References: <557438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557438#pullrequestreview-5348624878
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for packaging this and sticking with it through several rounds. My suggestions are mostly inline. A lot follow from just adding `subPackages` to only build upbrr instead of the dev tools. In particular, it circumvents the test patching issues completely.

On the ffmpeg question in the body, `ffmpeg-headless` is the right choice here. `ffmpeg` only adds a few capabilities that `upbrr` doesn't use, and my understanding is that the current recommendation is to add missing features individually, rather than reaching for `ffmpeg-full`. IMO if there are currently gaps with `ffmpeg-headless`, then users can easily overlay or it can be fixed in a followup PR.
