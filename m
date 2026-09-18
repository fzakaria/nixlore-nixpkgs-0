From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerion: disable automatic updates for aerion-creds
Date: Fri, 18 Sep 2026 14:31:06 +0000
Message-ID: <564573.c5731493878@nixpkgs.nixlore.dev>
In-Reply-To: <564573@nixpkgs.nixlore.dev>
References: <564573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564573#issuecomment-5731493878
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @onny, could you take a look at this when you get a chance?

I noticed an edge case with the update workflow for these two packages. During the recent 3.3 -> 3.4 bump, aerion-creds was picked up first by r-ryantm before the main aerion update script ran. Because aerion-creds lacked dedicated update logic, r-ryantm fell back to the default updater, leaving it only partially updated and missing hash changes for the other architecture.
