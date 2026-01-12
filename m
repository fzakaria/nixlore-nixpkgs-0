From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] better-adb-sync: init at 1.4.0
Date: Mon, 12 Jan 2026 05:38:52 +0000
Message-ID: <478934.c3736958625@nixpkgs.nixlore.dev>
In-Reply-To: <478934@nixpkgs.nixlore.dev>
References: <478934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478934#issuecomment-3736958625
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa Thanks for your review.

I have updated the derivation to fetch from upstream as requested. I've also added @lucc (who opened the other PR) as a maintainer.

Regarding project inactivity, while the upstream repo hasn't seen recent updates, this tool is significant because:
- It is the rewrite and successor to Google's own (now archived) [adb-sync](https://github.com/google/adb-sync) project. The legacy `adb-sync` is already packaged in Nixpkgs (`pkgs/by-name/ad/adb-sync`), even though it is archived and much older.
- There are currently no better drop-in alternatives for "smart" syncing over USB. Native `adb` lacks delta-sync capabilities (it copies everything every time), and setting up `rsync` on Android requires complex environment setup (like Termux).

Given its unique utility and the lack of viable alternatives, I believe it is valuable to have it in Nixpkgs. Does this look ready to merge?
