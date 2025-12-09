From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distroshelf: 1.0.15 -> 1.3.0
Date: Tue, 09 Dec 2025 14:52:56 +0000
Message-ID: <468565.c3632681033@nixpkgs.nixlore.dev>
In-Reply-To: <468565@nixpkgs.nixlore.dev>
References: <468565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468565#issuecomment-3632681033
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The terminal issue might come from the "vte" package. Maybe from here: https://gitlab.gnome.org/GNOME/vte/-/blob/master/src/spawn.cc#L320 but I'm not sure what to replace `/bin:/usr/bin` with. Maybe with `/run/current-system/sw/bin`

Edit, after patching vte by replacing `/bin:/usr/bin` with `/run/current-system/sw/bin` in `src/spawn.cc` and placing "distrobox" in environment.systemPackages, the terminal works... however I don't think this is a great solution, any other ideas?
