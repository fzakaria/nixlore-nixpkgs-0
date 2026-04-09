From: "LuckShiba" <LuckShiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapQtAppsHook: dont inherit NIXPKGS_QT6_QML_IMPORT_PATH
Date: Thu, 09 Apr 2026 06:06:54 +0000
Message-ID: <507734.c4211812581@nixpkgs.nixlore.dev>
In-Reply-To: <507734@nixpkgs.nixlore.dev>
References: <507734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507734#issuecomment-4211812581
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DMS maintainer here, wouldn't that actually make the variable useless at all, not loading the QML paths? This is surely not the right fix (in the best-case scenario, yes, this shouldn't be crashing at all with incompatible libraries).

I'd say that we, in DMS side, could add a special code to "wrap" every command it spawns removing that specific variable, but the thing I have against that is that environment variables always are expected to "leak" to children processes, which can cause other issues/confusion. In that case I'd recommend the user to configure as their launch prefix `systemd-run` or the compositor's spawn IPC command, to avoid leaking.

My take on this is that we should try to fix the QML crash issue instead to be a warning (if it doesn't get upstream soon we could even have it as a patch in Nixpkgs!) to also avoid future possible similar problems.
