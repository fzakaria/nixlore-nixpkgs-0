From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qmake: Searches for qmlcachegen in the wrong directory
Date: Tue, 12 May 2026 08:42:53 +0000
Message-ID: <486645.c4428792093@nixpkgs.nixlore.dev>
In-Reply-To: <486645@nixpkgs.nixlore.dev>
References: <486645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486645#issuecomment-4428792093
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our qmake needs to be patched to properly handle split builds, which is something no one particularly wanted to do for a long time, as very few things actually rely on this behavior. One workaround might be to replace qmake with a stub that points to some magic symlinkJoin-ed directory, but generally this is something that needs to be handled on the cxx-qt side, sadly...
