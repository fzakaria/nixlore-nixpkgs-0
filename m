From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3: fall back to packaged schemas for internal settings
Date: Wed, 09 Sep 2026 11:23:30 +0000
Message-ID: <507455.c5601027847@nixpkgs.nixlore.dev>
In-Reply-To: <507455@nixpkgs.nixlore.dev>
References: <507455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507455#issuecomment-5601027847
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree with @jtojnar that default-first approach is preferable over hardcoded-first for GTK specifically; but I didn't want to generalize that to the other call-sites. My personal opinion is that default-first might be better as a single general policy, but I think that decision should be left to the @NixOS/gnome team.

As we vendor in all emitted patches after applying that script, it should be possible to see if this causes any change on the other four callsites, no? If it does not cause any meaningful changes, I'd much prefer dropping all the conditional logic, and doing it consistently everywhere. Right now it feels like this additional conditional is added as we're a bit afraid of the blast radius, but it comes with a maintenance liability. We should at least exploring that option, and if needed, document the findings on why we need it in a comment next to the flag, for the next person wondering about it.
