From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot: 4.4.1-stable -> 4.5-stable
Date: Tue, 16 Sep 2025 16:53:10 +0000
Message-ID: <443435.c3299593034@nixpkgs.nixlore.dev>
In-Reply-To: <443435@nixpkgs.nixlore.dev>
References: <443435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443435#issuecomment-3299593034
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As the update script only seemed to be intended for patch updates, I just populated the hashes by building the package after doing all the boilerplate work by hand, and then ran fetchdeps manually to generate the deps.json.

Ah, okay.  I copied over the file from 4.4 and run the update script, which required the change above.  I think the update script might have been broken along the way somewhere.

> Currently seeing this build failure (in the both the normal and the mono variant):

This seems to be happening because the system freetype2 include path (from `pkg-config fontconfig --cflags`) is being searched first when building the embedded freetype2.  I'll see if I can track down why this doesn't happen in 4.4.
