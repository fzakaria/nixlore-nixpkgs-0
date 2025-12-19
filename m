From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: fix filebrowser crash on Gnome 49
Date: Fri, 19 Dec 2025 18:54:50 +0000
Message-ID: <470594.c3676159184@nixpkgs.nixlore.dev>
In-Reply-To: <470594@nixpkgs.nixlore.dev>
References: <470594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470594#issuecomment-3676159184
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, by bad, just add back wrapGAppsHook3 to nativeBuildInputs , add `"\${gappsWrapperArgs[@]}"` to qtWrapperArgs and set dontWrapGApps=true .

I faultly deleted wrapGAppsHook3 cause i think `gappsWrapperArgs` was an empty string after running wrapGAppsHook.
This is wrong because wrapGAppsHook3 propagate hooks from gtk3 which set GSETTINGS_SCHEMAS_PATH and then XDG_DATA_DIRS in `gappsWrapperArgs`.
